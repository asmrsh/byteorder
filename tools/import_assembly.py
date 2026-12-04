"""Translate freestanding LLVM assembly for GNU as."""
import os
import pathlib
import re
import subprocess
import sys
import tempfile


def strip_debug(source: str) -> str:
    # Keep CFI for stack walking. The original LLVM output retains its DWARF.
    lines = []
    debug_section = False
    for line in source.splitlines():
        directive = line.lstrip()
        if re.match(r'\.section\s+', directive):
            section = directive.split(None, 1)[1].split(",", 1)[0].strip('"')
            debug_section = section.startswith(".debug_")
        if directive.startswith(".ident"):
            debug_section = False
        if not debug_section and not re.match(r'\.(?:loc\s|file\s+\d+\s)', directive):
            lines.append(line.rstrip())
    return "\n".join(lines) + "\n"


def undefined_symbols(source: str) -> set[str]:
    with tempfile.TemporaryDirectory(prefix="asmr-import-") as tmp:
        obj = pathlib.Path(tmp) / "kernel.o"
        subprocess.run(
            ["as", "--fatal-warnings", "-o", str(obj), "-"],
            input=source, text=True, check=True,
        )
        output = subprocess.check_output(["nm", "-u", str(obj)], text=True)
    return {line.split()[-1] for line in output.splitlines() if line.strip()}


def main() -> None:
    package, raw, destination = sys.argv[1:]
    source = strip_debug(pathlib.Path(raw).read_text())
    source = re.sub(
        r"^[ \t]*\.prefalign[ \t]+(\d+),[ \t]*\.L\w+,[ \t]*nop[ \t]*$",
        r"\t.p2align\t\1", source, flags=re.MULTILINE,
    )
    source = re.sub(r"^\t", "    ", source, flags=re.MULTILINE)
    source = re.sub(r"^\.Lfunc_begin[0-9]+:\n", "", source, flags=re.MULTILINE)
    remaining = undefined_symbols(source) - {"_GLOBAL_OFFSET_TABLE_"}
    if remaining:
        raise SystemExit(f"{package}: unresolved symbols {sorted(remaining)}")
    api = pathlib.Path("include", package, "api.inc").read_text()
    contracts = dict(re.findall(r"^\.extern[ \t]+(\w+)[ \t]+#[ \t]+(in: .+)$", api, re.M))
    exports = set(re.findall(r"^[ \t]*\.globl[ \t]+(\w+)$", source, re.M))
    if exports != contracts.keys():
        raise SystemExit(f"{package}: API differs from exported symbols {sorted(exports ^ contracts.keys())}")
    c_header = pathlib.Path("include", package, f"{package}.h").read_text()
    prototypes = set(re.findall(rf"^\w+[ \t]+({re.escape(package)}_\w+)[ \t]*\(", c_header, re.M))
    if prototypes != exports:
        raise SystemExit(f"{package}: C prototypes differ from exported symbols {sorted(exports ^ prototypes)}")
    for symbol, contract in contracts.items():
        source = source.replace(f"\n{symbol}:\n", f"\n{symbol}: # asmr-api: {contract}\n")
    header = (
        f"# Generated from reference/ with tools/export.sh.\n"
        "# The reference toolchain and upstream commits are recorded in README.md and Cargo.lock.\n"
        "# SPDX-FileCopyrightText: 2026 LIghtJUNction (assembly adaptation)\n"
    )
    header += pathlib.Path("tools/byteorder-functions.inc.in").read_text() + "\n"
    destination = pathlib.Path(destination)
    with tempfile.TemporaryDirectory(prefix=".import-", dir=destination.parent) as directory:
        candidate = pathlib.Path(directory) / destination.name
        candidate.write_text(header + source)
        command = [os.environ.get("GAS_MACRO", "gas-macro"), "apply", candidate, "--net-positive"]
        subprocess.run([*command, "--globals", "--only-rule", "globl_list"], check=True)
        subprocess.run(
            [*command, "--local", "--only-rule", "bo_function", "--only-rule", "bo_return"],
            check=True,
        )
        candidate.replace(destination)


if __name__ == "__main__":
    main()
