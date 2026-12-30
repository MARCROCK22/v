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


const own = 5

fn main() {
	$if o_size == 5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if o_size == 6 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if o_size != 5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if o_size != 6 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if o_size < 5 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if o_size < 6 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if o_size <= 5 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if o_size <= 4 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if o_size > 4 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if o_size > 5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if o_size >= 5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if o_size >= 6 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if 5 == o_size {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if 4 < o_size {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if 5 >= o_size {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if 6 <= o_size {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if o_zero == 0 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if o_size == o_size {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if o_size > o_zero {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if o_size == o_zero {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if (o_size) == 5 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if o_size==5 {
		println('21 then')
	} $else {
		println('21 else')
	}
	$if own == o_size {
		println('22 then')
	} $else {
		println('22 else')
	}
	$if o_size == own {
		println('23 then')
	} $else {
		println('23 else')
	}
	$if own < o_size {
		println('24 then')
	} $else {
		println('24 else')
	}
}
