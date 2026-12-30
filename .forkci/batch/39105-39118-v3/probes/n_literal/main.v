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
const c_right = a + 100
const c_left = 100 + a
const c_too_large = a + 300
const c_too_large_left = 300 - b
const c_small = 1 - a + 300
const c_three = a + a + 10
const c_grouped = (a + b) + 300
const c_mul = 2 * a

fn run_right() int {
	mut v_a := u8(200)
	return int(v_a + 100)
}

fn run_left() int {
	mut v_a := u8(200)
	return int(100 + v_a)
}

fn run_too_large() int {
	mut v_a := u8(200)
	return int(v_a + 300)
}

fn run_too_large_left() int {
	mut v_b := u8(100)
	return int(300 - v_b)
}

fn run_small() int {
	mut v_a := u8(200)
	return int(1 - v_a + 300)
}

fn run_three() int {
	mut v_a := u8(200)
	return int(v_a + v_a + 10)
}

fn run_grouped() int {
	mut v_a := u8(200)
	mut v_b := u8(100)
	return int((v_a + v_b) + 300)
}

fn run_mul() int {
	mut v_a := u8(200)
	return int(2 * v_a)
}

fn main() {
	show('right', [c_right]u8{}.len, int(c_right), run_right())
	show('left', [c_left]u8{}.len, int(c_left), run_left())
	show('too_large', [c_too_large]u8{}.len, int(c_too_large), run_too_large())
	show('too_large_left', [c_too_large_left]u8{}.len, int(c_too_large_left), run_too_large_left())
	show('small', [c_small]u8{}.len, int(c_small), run_small())
	show('three', [c_three]u8{}.len, int(c_three), run_three())
	show('grouped', [c_grouped]u8{}.len, int(c_grouped), run_grouped())
	show('mul', [c_mul]u8{}.len, int(c_mul), run_mul())
}
