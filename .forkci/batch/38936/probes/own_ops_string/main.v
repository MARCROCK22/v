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


const own = 'x'

fn main() {
	$if o_name == 'x' {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if o_name != 'x' {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if o_name == 'y' {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if 'x' == o_name {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if o_name < 'y' {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if o_name >= 'y' {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if o_name == "x" {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if o_empty == '' {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if o_name in ['w', 'x'] {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if o_name !in ['w', 'x'] {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if o_path.contains(' is ') {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if o_path == 'a/b is c' {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if o_path != 'a/b is c' {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if o_path.starts_with('a/') {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if o_path.ends_with('/') {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if o_path.len == 8 {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if o_name.len > 1 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if o_path[0..1] == 'a' {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if o_name + 'y' == 'xy' {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if o_name.to_upper() == 'X' {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if own == o_name {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if 'b' in o_path {
		println('21 then')
	} $else {
		println('21 else')
	}
}
