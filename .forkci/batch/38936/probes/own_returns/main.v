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


fn both(n int) int {
	$if o_size == 5 {
		return n + 10
	} $else {
		return n
	}
}

fn early(n int) int {
	$if o_on {
		if n == 2 {
			return 12
		}
	}
	return 0
}

fn result(n int) !int {
	$if o_off {
		return error('off')
	} $else {
		if n < 0 {
			return error('negative')
		}
	}
	return n
}

fn main() {
	println(both(1))
	println(early(2))
	println(result(1) or { 0 })
	println(result(-1) or { -9 })
}
