use byteorder::{BigEndian, ByteOrder, LittleEndian};

macro_rules! verify_conversion {
    ($data:expr, $read:ident, $write:ident, $order:ty, $read_ref:ident, $write_ref:ident, $width:ty) => {{
        unsafe extern "C" {
            fn $read(p: *const u8) -> $width;
            fn $write(p: *mut u8, value: $width);
        }
        let source = $data;
        let expected = <$order>::$read_ref(source);
        assert_eq!(unsafe { $read(source.as_ptr()) }, expected);
        let changed = expected.rotate_left(5);
        let mut actual = [0xA5; 10];
        let mut reference = actual;
        <$order>::$write_ref(&mut reference[1..], changed);
        unsafe { $write(actual.as_mut_ptr().add(1), changed) };
        assert_eq!(actual, reference);
    }};
}

fn verify_byteorder(data: &[u8]) {
    for offset in 0..1024 {
        let bytes = &data[offset..offset + 8];
        verify_conversion!(
            bytes,
            byteorder_read_be16,
            byteorder_write_be16,
            BigEndian,
            read_u16,
            write_u16,
            u16
        );
        verify_conversion!(
            bytes,
            byteorder_read_le16,
            byteorder_write_le16,
            LittleEndian,
            read_u16,
            write_u16,
            u16
        );
        verify_conversion!(
            bytes,
            byteorder_read_be32,
            byteorder_write_be32,
            BigEndian,
            read_u32,
            write_u32,
            u32
        );
        verify_conversion!(
            bytes,
            byteorder_read_le32,
            byteorder_write_le32,
            LittleEndian,
            read_u32,
            write_u32,
            u32
        );
        verify_conversion!(
            bytes,
            byteorder_read_be64,
            byteorder_write_be64,
            BigEndian,
            read_u64,
            write_u64,
            u64
        );
        verify_conversion!(
            bytes,
            byteorder_read_le64,
            byteorder_write_le64,
            LittleEndian,
            read_u64,
            write_u64,
            u64
        );
    }
    println!("byteorder: six read/write pairs across 1024 offsets");
}

fn main() {
    let _ = option_env!("ASMR_VERIFY_LINK");
    let mut state = 0x48d6_62ae_914e_9f31_u64;
    let data: Vec<u8> = (0..65536)
        .map(|_| {
            state ^= state << 13;
            state ^= state >> 7;
            state ^= state << 17;
            state as u8
        })
        .collect();
    verify_byteorder(&data);
}
