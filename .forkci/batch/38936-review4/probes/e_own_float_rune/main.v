module main

const ratio = 1.5
const small = 0.25
const size = 5
const letter = `a`
const newline = `\n`
const big = ratio > 1.2

fn main() {
	$if ratio > 1.2 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if ratio < 1.2 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if ratio >= 1.5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if ratio <= 1.4 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if 1.2 < ratio {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if ratio > 2 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if ratio == 1.5 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if ratio == 1.50 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if ratio != 1.50 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if small < 0.5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if letter == `a` {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if letter == `b` {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if letter != `a` {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if newline == `\n` {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if big {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if ratio > 1.2 && size == 5 {
		println('15 then')
	} $else {
		println('15 else')
	}
}
