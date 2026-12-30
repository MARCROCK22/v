module main

type ONum = int
type OText = string

enum OKind {
	red
	green
}

struct OBox {
	n int
}

const o_size = 5
const o_zero = 0
const o_hex = 0x10
const o_big = 1_000_000
const o_on = true
const o_off = false
const o_name = 'x'
const o_path = 'a/b is c'
const o_empty = ''
const o_ratio = 1.5
const o_letter = `a`
const o_newline = `\n`
const o_mode = OKind.red
const o_doubled = o_size * 2
const o_casted = u8(5)
const o_minus = -5
const o_hidden = 5

fn five() int {
	return 5
}

fn use() int {
	return o_hidden
}



fn main() {
	$if o_size == 6 {
		println(does_not_exist(3))
		x := undefined_name
	} $else {
		println('else')
	}
	$if o_size == 5 {
		println('then')
	} $else {
		a_missing_function()
	}
	$if !o_on {
		println(shape.no_such_constant)
	}
}
