// Constants of types narrower than `int` keep their wrapped value in comparisons
// and arithmetic, not the `int` value that C computes for the expression.
const u16_wrapped = u16(1) - u16(3)
const i16_wrapped = i16(32767) + i16(1)
const i8_wrapped = i8(127) * i8(127)
const i8_shifted = i8(7) << 5
const u8_wrapped = u8(250) + u8(10)

fn test_narrow_integer_constants_compare_with_their_wrapped_value() {
	assert u16_wrapped == 65534
	assert u16_wrapped == u16(65534)
	assert i16_wrapped == -32768
	assert i8_wrapped == 1
	assert i8_shifted == -32
	assert u8_wrapped == 4
	runtime := u16(1)
	assert u16_wrapped == runtime - u16(3)
	assert u16_wrapped > u16(60000)
	assert i16_wrapped < 0
}

fn test_narrow_integer_constants_in_expressions() {
	assert u16_wrapped / 2 == 32767
	assert i8_shifted + 1 == -31
	values := [u16_wrapped, 1]
	assert values[0] == 65534
	assert '${u16_wrapped} ${i16_wrapped} ${i8_wrapped} ${i8_shifted}' == '65534 -32768 1 -32'
}

const u8_large = u8(200)
const u8_sum = u8_large + u8_large
const i8_low = i8(-128)
const from_sum = u64(u8_sum) + 1
const from_half = (u8_large + u8_large) / 2
const from_comparison = u8_large + u8_large == u8(144)
const from_complement = int(~u8(0)) - 1
const from_negation = int(-i8_low)
const from_difference = u64(u8(1) - u8(2))
const from_product = int(u8(16) * u8(17))
const from_shift = int(u8(255) << 4)
const from_u16 = u64(u16(40000) + u16(40000))
const from_quotient = int(i8_low / i8(-1))
const from_i16_quotient = int(i16(-32768) / i16(-1))
const in_fixed_array = [u64(u8_sum), u64(~u8(1))]!

// The wrapped value is also the one that another constant reads.
fn test_narrow_integer_constants_inside_other_constants() {
	assert u8_sum == 144
	assert from_sum == 145
	assert from_half == 72
	assert from_comparison
	assert from_complement == 254
	assert from_negation == -128
	assert from_difference == 255
	assert from_product == 16
	assert from_shift == 240
	assert from_u16 == 14464
	assert from_quotient == -128
	assert from_i16_quotient == -32768
	assert in_fixed_array == [u64(144), 254]!
}
