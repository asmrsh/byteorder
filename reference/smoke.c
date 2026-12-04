#include "byteorder/byteorder.h"

int verify_freestanding(void) {
    uint8_t output[4];
    byteorder_write_be32(output, UINT32_C(0x12345678));
    return byteorder_read_le32(output) != UINT32_C(0x78563412);
}
