module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

fn main() {
	$if low ** 2 == 25 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if -low ** 2 == -25 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if ~low ** 2 == -26 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if low ** 3 == -125 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if low ** 2 == -25 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if low << 1 == -10 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if low << 3 == -40 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if low >> 1 == -3 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if low == -5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if low == 5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if low != -5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if low < -4 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if low in [-5, 3] {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if low !in [-5] {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if low + 5 == 0 {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if size + low == 0 {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if low & 0xff == 251 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if ratio * 2 == -3.0 {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if -ratio > 1 {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if size == 5 && low == -5 {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if low == 5 || size == 4 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if !(low == 5) {
		println('21 then')
	} $else {
		println('21 else')
	}
}
