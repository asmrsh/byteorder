#![no_std]

include!("panic.rs");

use byteorder::{BigEndian, ByteOrder, LittleEndian};

macro_rules! converters {
    ($read:ident, $write:ident, $type:ty, $method_read:ident, $method_write:ident, $order:ty) => {
        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $read(p: *const u8) -> $type {
            let bytes = unsafe { &*p.cast::<[u8; size_of::<$type>()]>() };
            <$order>::$method_read(bytes)
        }

        #[unsafe(no_mangle)]
        pub unsafe extern "C" fn $write(p: *mut u8, value: $type) {
            let bytes = unsafe { &mut *p.cast::<[u8; size_of::<$type>()]>() };
            <$order>::$method_write(bytes, value);
        }
    };
}

converters!(
    byteorder_read_be16,
    byteorder_write_be16,
    u16,
    read_u16,
    write_u16,
    BigEndian
);
converters!(
    byteorder_read_le16,
    byteorder_write_le16,
    u16,
    read_u16,
    write_u16,
    LittleEndian
);
converters!(
    byteorder_read_be32,
    byteorder_write_be32,
    u32,
    read_u32,
    write_u32,
    BigEndian
);
converters!(
    byteorder_read_le32,
    byteorder_write_le32,
    u32,
    read_u32,
    write_u32,
    LittleEndian
);
converters!(
    byteorder_read_be64,
    byteorder_write_be64,
    u64,
    read_u64,
    write_u64,
    BigEndian
);
converters!(
    byteorder_read_le64,
    byteorder_write_le64,
    u64,
    read_u64,
    write_u64,
    LittleEndian
);
