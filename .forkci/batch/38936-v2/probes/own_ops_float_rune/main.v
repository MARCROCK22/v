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


const own = 1.5

fn main() {
	$if o_ratio == 1.5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if o_ratio != 1.5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if o_ratio == 1.50 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if o_ratio == 2.5 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if o_letter == `a` {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if o_letter != `a` {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if o_letter == `b` {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if o_ratio > 1.0 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if o_ratio < 1.5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if o_ratio >= 1.5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if o_ratio <= 1 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if 2 > o_ratio {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if o_newline == `\n` {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if own > 1.0 {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if own == 1.5 {
		println('14 then')
	} $else {
		println('14 else')
	}
}
