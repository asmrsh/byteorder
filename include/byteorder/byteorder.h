#ifndef ASMR_BYTEORDER_H
#define ASMR_BYTEORDER_H
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Each pointer must address the width of the integer in accessible bytes.
 * Unaligned input and output are supported. */
uint16_t byteorder_read_be16(const uint8_t *input);
void byteorder_write_be16(uint8_t *out, uint16_t value);
uint16_t byteorder_read_le16(const uint8_t *input);
void byteorder_write_le16(uint8_t *out, uint16_t value);
uint32_t byteorder_read_be32(const uint8_t *input);
void byteorder_write_be32(uint8_t *out, uint32_t value);
uint32_t byteorder_read_le32(const uint8_t *input);
void byteorder_write_le32(uint8_t *out, uint32_t value);
uint64_t byteorder_read_be64(const uint8_t *input);
void byteorder_write_be64(uint8_t *out, uint64_t value);
uint64_t byteorder_read_le64(const uint8_t *input);
void byteorder_write_le64(uint8_t *out, uint64_t value);

#ifdef __cplusplus
}
#endif
#endif
