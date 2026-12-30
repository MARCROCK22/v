fn show(name string, length int, constant int, runtime int) {
	if length == constant && length == runtime {
		println('${name} ${length}')
	} else {
		println('${name} length ${length}, constant ${constant}, run time ${runtime}')
	}
}

const n = 100
const typed = int(100)
const small = u8(200)
const c_add = n + 1
const c_expr = 2 * (n + 1)
const c_div = n / 7
const c_mod = n % 7
const c_shift = 1 << 10
const c_shift_back = n >> 2
const c_sub = n - 300 + 301
const c_bits = (n | 3) & 0x7f ^ 1
const c_named = small + n
const c_typed_int = small + typed
const c_hex = 0x10 + 0b11

fn run_add() int {
	return int(n + 1)
}

fn run_expr() int {
	return int(2 * (n + 1))
}

fn run_div() int {
	return int(n / 7)
}

fn run_mod() int {
	return int(n % 7)
}

fn run_shift() int {
	return int(1 << 10)
}

fn run_shift_back() int {
	return int(n >> 2)
}

fn run_sub() int {
	return int(n - 300 + 301)
}

fn run_bits() int {
	return int((n | 3) & 0x7f ^ 1)
}

fn run_named() int {
	mut v_small := u8(200)
	return int(v_small + n)
}

fn run_typed_int() int {
	mut v_small := u8(200)
	return int(v_small + typed)
}

fn run_hex() int {
	return int(0x10 + 0b11)
}

fn main() {
	show('add', [n + 1]u8{}.len, int(c_add), run_add())
	show('expr', [2 * (n + 1)]u8{}.len, int(c_expr), run_expr())
	show('div', [n / 7]u8{}.len, int(c_div), run_div())
	show('mod', [n % 7]u8{}.len, int(c_mod), run_mod())
	show('shift', [1 << 10]u8{}.len, int(c_shift), run_shift())
	show('shift_back', [n >> 2]u8{}.len, int(c_shift_back), run_shift_back())
	show('sub', [n - 300 + 301]u8{}.len, int(c_sub), run_sub())
	show('bits', [(n | 3) & 0x7f ^ 1]u8{}.len, int(c_bits), run_bits())
	show('named', [small + n]u8{}.len, int(c_named), run_named())
	show('typed_int', [small + typed]u8{}.len, int(c_typed_int), run_typed_int())
	show('hex', [0x10 + 0b11]u8{}.len, int(c_hex), run_hex())
}
