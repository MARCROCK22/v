const kb = 1024

const buf_siz = 2 * kb

fn test_consts() {
	assert kb == 1024
	assert buf_siz == 2 * kb
	assert buf_siz == 2048
	println(buf_siz)
}

fn test_fixed_size_array_can_use_a_known_comptime_const_as_its_size() {
	buf := [buf_siz]u8{}
	println(buf.len)
	assert buf.len == 2048
}

fn test_fixed_size_array_using_a_known_int_expression_directly_as_its_size() {
	zbuf := [5 + 20 * 10]u8{}
	assert zbuf.len == 205
}

fn test_fixed_size_array_using_a_known_int_expression_with_const_as_its_size() {
	zbuf := [2 * kb]u8{}
	assert zbuf.len == 2048
}

const c_a_s = 1
const c_b_s = 1 + 1
const c_c_s = c_b_s + 1

fn test_consant_array_size() {
	mut a := [c_a_s]int{}
	a = [1]!
	mut b := [c_b_s]int{}
	b = [1, 2]!
}

// for 19593
// test const was declared below struct fixed array fields declaration
struct Foo {
	arr [width][2][width + 1]f64
}

fn test_const_below_at_struct_fixed_array_fields() {
	foo := Foo{}
	assert foo.arr.len == 2
	assert foo.arr[0].len == 2
	assert foo.arr[0][0].len == 3
	assert foo.arr == [[[0.0, 0.0, 0.0]!, [0.0, 0.0, 0.0]!]!, [[0.0, 0.0, 0.0]!, [0.0, 0.0, 0.0]!]!]!
}

// for issue 20311
// when using a const variable to define a fixed array size,
// if the const variable is defined below or in another module, the size value will not be calculated correctly.
fn test_const_below_at_fixed_array() {
	arr := [width][2][width + 1]f64{}
	assert arr.len == 2
	assert arr[0].len == 2
	assert arr[0][0].len == 3
	assert arr == [[[0.0, 0.0, 0.0]!, [0.0, 0.0, 0.0]!]!, [[0.0, 0.0, 0.0]!, [0.0, 0.0, 0.0]!]!]!
}

// do not move this definition,
// it must be below `struct Foo {...}` and `fn test_const_below_at_fixed_array()`.
const width = 2

// https://github.com/vlang/v/issues/39118
const narrow = u8(200)
const narrow_sum = narrow + narrow
const narrow_product = u16(300) * 300
const narrow_shift = u8(255) << 4
const narrow_complement = int(~u8(5)) - 240
const narrow_unsigned_shift = i8(-1) >>> 1
const narrow_quotient = (narrow + narrow) / 2
const hundred = 100
const narrow_with_literal = narrow + hundred
const too_large_literal = narrow + 300
const wide_sum = int(narrow) + int(narrow)
const wider_sum = narrow + u16(narrow)
const narrow_count = int(narrow_sum)
const adapted_sum = (narrow + 300) + u16(65200)
const adapted_shift = u8(250) + (1 << typed_count)
const typed_count = u8(3)
const cast_in_count = u8(250) + (1 << u8(3))
const named_cast = u8(250) + eight
const eight = int(8)

struct NarrowSizes {
	sum [narrow_sum]u8
}

fn narrow_len(values [narrow_sum]u8) int {
	return values.len
}

fn test_size_is_the_value_of_a_narrow_const() {
	sum := [narrow_sum]u8{}
	assert sum.len == 144
	assert sum.len == int(narrow_sum)
	assert sizeof(sum) == 144
	assert narrow_len(sum) == 144
	assert NarrowSizes{}.sum.len == 144
	mut visited := 0
	for _ in sum {
		visited++
	}
	assert visited == 144
	// The same number as a value and as a length.
	count := [narrow_count]u8{}
	assert count.len == 144
	assert count.len == narrow_count
}

fn test_size_wraps_for_each_operator() {
	product := [narrow_product]u8{}
	assert product.len == 24464
	shift := [narrow_shift]u8{}
	assert shift.len == 240
	complement := [narrow_complement]u8{}
	assert complement.len == 10
	unsigned_shift := [narrow_unsigned_shift]u8{}
	assert unsigned_shift.len == 127
	quotient := [narrow_quotient]u8{}
	assert quotient.len == 72
}

fn test_size_wraps_in_an_expression() {
	names := [narrow + narrow]u8{}
	assert names.len == 144
	casts := [u8(200) + u8(200)]u8{}
	assert casts.len == 144
	parentheses := [(narrow + narrow) / 2]u8{}
	assert parentheses.len == 72
	inner_cast := [int(narrow + narrow) + 1]u8{}
	assert inner_cast.len == 145
}

fn test_size_has_the_type_of_the_operation() {
	with_literal := [narrow_with_literal]u8{}
	assert with_literal.len == 44
	assert with_literal.len == int(narrow_with_literal)
	too_large := [too_large_literal]u8{}
	assert too_large.len == 500
	assert too_large.len == too_large_literal
	wide := [wide_sum]u8{}
	assert wide.len == 400
	wider := [wider_sum]u8{}
	assert wider.len == 400
	assert wider.len == int(wider_sum)
}

// An `int` without a cast in its own text takes the type of the other operand.
fn test_size_with_an_int_that_has_a_cast() {
	sum := [adapted_sum]u8{}
	assert sum.len == 164
	assert sum.len == int(adapted_sum)
	shift := [adapted_shift]u8{}
	assert shift.len == 2
	assert shift.len == int(adapted_shift)
	cast_count := [cast_in_count]u8{}
	assert cast_count.len == 258
	assert cast_count.len == cast_in_count
	in_text := [u8(250) + (1 << u8(3))]u8{}
	assert in_text.len == 258
	constant := [named_cast]u8{}
	assert constant.len == 2
	assert constant.len == int(named_cast)
}
