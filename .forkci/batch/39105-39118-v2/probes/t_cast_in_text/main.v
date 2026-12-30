fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const a = u8(200)
const b = u8(253)
const wide = u16(65200)
const five = int(5)
const ten = 10
const three = u8(3)
const c_large_literal = (a + 300) + wide
const c_large_cast = (u8(200) + 300) + wide
const c_named = b + five
const c_cast = b + int(5)
const c_cast_twice = b + five * int(1)
const c_shift_cast = b + (4 << u8(1))
const c_shift_named = b + (4 << three)
const c_negative = (u8(5) + -ten) + 30
const c_grouped = (b + five) + int(wide)
const c_unsigned_shift = (ten >>> 1) + b

fn run_large_literal() int {
	return int((a + 300) + wide)
}

fn run_large_cast() int {
	return int((u8(200) + 300) + wide)
}

fn run_named() int {
	return int(b + five)
}

fn run_cast() int {
	return int(b + int(5))
}

fn run_cast_twice() int {
	return int(b + five * int(1))
}

fn run_shift_cast() int {
	return int(b + (4 << u8(1)))
}

fn run_shift_named() int {
	return int(b + (4 << three))
}

fn run_negative() int {
	return int((u8(5) + -ten) + 30)
}

fn run_grouped() int {
	return int((b + five) + int(wide))
}

fn run_unsigned_shift() int {
	return int((ten >>> 1) + b)
}

fn main() {
	show('large_literal', [(a + 300) + wide]u8{}.len, int(c_large_literal), run_large_literal())
	show('large_cast', [(u8(200) + 300) + wide]u8{}.len, int(c_large_cast), run_large_cast())
	show('named', [b + five]u8{}.len, int(c_named), run_named())
	show('cast', [b + int(5)]u8{}.len, int(c_cast), run_cast())
	show('cast_twice', [b + five * int(1)]u8{}.len, int(c_cast_twice), run_cast_twice())
	show('shift_cast', [b + (4 << u8(1))]u8{}.len, int(c_shift_cast), run_shift_cast())
	show('shift_named', [b + (4 << three)]u8{}.len, int(c_shift_named), run_shift_named())
	show('negative', [(u8(5) + -ten) + 30]u8{}.len, int(c_negative), run_negative())
	show('grouped', [(b + five) + int(wide)]u8{}.len, int(c_grouped), run_grouped())
	show('unsigned_shift', [(ten >>> 1) + b]u8{}.len, int(c_unsigned_shift), run_unsigned_shift())
}
