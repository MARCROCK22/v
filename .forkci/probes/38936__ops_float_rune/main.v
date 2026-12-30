module main

import shape

const own = 1.5

fn main() {
	$if shape.ratio == 1.5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.ratio != 1.5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.ratio == 1.50 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.ratio == 2.5 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.letter == `a` {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.letter != `a` {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.letter == `b` {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.ratio > 1.0 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.ratio < 1.5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.ratio >= 1.5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.ratio <= 1 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if 2 > shape.ratio {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if shape.newline == `\n` {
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
