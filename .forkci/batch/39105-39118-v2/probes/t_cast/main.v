fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a = u8(200)
const b = u8(100)
const i = i8(-100)
const wide = u16(300)
const long = u32(70000)
const c_int_each = int(a) + int(b)
const c_int_sum = int(a + b)
const c_int_sum_more = int(a + b) + 1000
const c_narrow = u8(wide)
const c_narrow_more = u8(wide) + a
const c_to_u16 = u16(a) + b
const c_signed = -int(i8(a))
const c_back = int(u8(i))
const c_nested = u16(u8(wide + 1)) * 10
const c_negate = int(-b) + 1000
const c_i8_wraps = int(i8(b) + i8(b)) + 1000
const c_literal_cast = u8(200) + u8(100)
const c_u64 = u64(a + b) + 5
const c_i16 = i16(a) + 100

fn run_int_each() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(int(v_a) + int(v_b))
}

fn run_int_sum() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(int(v_a + v_b))
}

fn run_int_sum_more() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(int(v_a + v_b) + 1000)
}

fn run_narrow() int {
	mut v_wide := u16(300)
	return int(u8(v_wide))
}

fn run_narrow_more() int {
	mut v_a := u8(200)
	mut v_wide := u16(300)
	return int(u8(v_wide) + v_a)
}

fn run_to_u16() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(u16(v_a) + v_b)
}

fn run_signed() int {
	mut v_a := u8(200)
	return int(-int(i8(v_a)))
}

fn run_back() int {
	mut v_i := i8(-100)
	return int(int(u8(v_i)))
}

fn run_nested() int {
	mut v_wide := u16(300)
	return int(u16(u8(v_wide + 1)) * 10)
}

fn run_negate() int {
	mut v_b := u8(100)
	return int(int(-v_b) + 1000)
}

fn run_i8_wraps() int {
	mut v_b := u8(100)
	return int(int(i8(v_b) + i8(v_b)) + 1000)
}

fn run_literal_cast() int {
	return int(u8(200) + u8(100))
}

fn run_u64() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(u64(v_a + v_b) + 5)
}

fn run_i16() int {
	mut v_a := u8(200)
	return int(i16(v_a) + 100)
}

fn main() {
	show('int_each', [int(a) + int(b)]u8{}.len, int(c_int_each), run_int_each())
	show('int_sum', [int(a + b)]u8{}.len, int(c_int_sum), run_int_sum())
	show('int_sum_more', [int(a + b) + 1000]u8{}.len, int(c_int_sum_more), run_int_sum_more())
	show('narrow', [u8(wide)]u8{}.len, int(c_narrow), run_narrow())
	show('narrow_more', [u8(wide) + a]u8{}.len, int(c_narrow_more), run_narrow_more())
	show('to_u16', [u16(a) + b]u8{}.len, int(c_to_u16), run_to_u16())
	show('signed', [-int(i8(a))]u8{}.len, int(c_signed), run_signed())
	show('back', [int(u8(i))]u8{}.len, int(c_back), run_back())
	show('nested', [u16(u8(wide + 1)) * 10]u8{}.len, int(c_nested), run_nested())
	show('negate', [int(-b) + 1000]u8{}.len, int(c_negate), run_negate())
	show('i8_wraps', [int(i8(b) + i8(b)) + 1000]u8{}.len, int(c_i8_wraps), run_i8_wraps())
	show('literal_cast', [u8(200) + u8(100)]u8{}.len, int(c_literal_cast), run_literal_cast())
	show('u64', [u64(a + b) + 5]u8{}.len, int(c_u64), run_u64())
	show('i16', [i16(a) + 100]u8{}.len, int(c_i16), run_i16())
}
