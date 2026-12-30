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
const c_u8_u16 = a + wide
const c_u16_u8 = wide + a
const c_u8_u32 = a * long / long
const c_u8_int = a + int(b)
const c_int_u8 = int(b) + a
const c_i8_int = -(i + int(-100))
const c_u16_u16 = wide * wide
const c_left_shift = a << (wide % 8)

fn run_u8_u16() int {
	mut v_a := u8(200)
	mut v_wide := u16(300)
	return int(v_a + v_wide)
}

fn run_u16_u8() int {
	mut v_a := u8(200)
	mut v_wide := u16(300)
	return int(v_wide + v_a)
}

fn run_u8_u32() int {
	mut v_a := u8(200)
	mut v_long := u32(70000)
	return int(v_a * v_long / v_long)
}

fn run_u8_int() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(v_a + int(v_b))
}

fn run_int_u8() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int(int(v_b) + v_a)
}

fn run_i8_int() int {
	mut v_i := i8(-100)
	return int(-(v_i + int(-100)))
}

fn run_u16_u16() int {
	mut v_wide := u16(300)
	return int(v_wide * v_wide)
}

fn run_left_shift() int {
	mut v_a := u8(200)
	mut v_wide := u16(300)
	return int(v_a << (v_wide % 8))
}

fn main() {
	show('u8_u16', [a + wide]u8{}.len, int(c_u8_u16), run_u8_u16())
	show('u16_u8', [wide + a]u8{}.len, int(c_u16_u8), run_u16_u8())
	show('u8_u32', [a * long / long]u8{}.len, int(c_u8_u32), run_u8_u32())
	show('u8_int', [a + int(b)]u8{}.len, int(c_u8_int), run_u8_int())
	show('int_u8', [int(b) + a]u8{}.len, int(c_int_u8), run_int_u8())
	show('i8_int', [-(i + int(-100))]u8{}.len, int(c_i8_int), run_i8_int())
	show('u16_u16', [wide * wide]u8{}.len, int(c_u16_u16), run_u16_u16())
	show('left_shift', [a << (wide % 8)]u8{}.len, int(c_left_shift), run_left_shift())
}
