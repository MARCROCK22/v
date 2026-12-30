module main

import shape

fn main() {
	$if shape.five + 1 == 6 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.five + 1 == 2 * 3 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.five + 1 != 6 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.five - 1 == 4 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.five - 3 - 2 == 0 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.five * 2 != 10 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.five * shape.two == 10 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.five / 2 == 2 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.five % 2 == 1 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if 20 / shape.five / 2 == 2 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.five * (shape.two + 1) == 15 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if shape.five + shape.two * 3 == 11 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if shape.five | 2 == 7 {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if shape.five ^ 1 == 4 {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if shape.five + 1 == 6 && shape.on {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if !(shape.five + 1 == 6) {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if shape.five + 1 == 7 || shape.five - 1 == 4 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if -1 + shape.five == 4 {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if shape.five - -1 == 6 {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if shape.five - shape.minus == 10 {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if shape.minus + 5 == 0 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if shape.minus * 2 == -10 {
		println('21 then')
	} $else {
		println('21 else')
	}
	$if shape.minus / 2 == -2 {
		println('22 then')
	} $else {
		println('22 else')
	}
	$if shape.minus % 3 == -2 {
		println('23 then')
	} $else {
		println('23 else')
	}
	$if shape.five - 1 < -4 || shape.five % 2 == 1 {
		println('24 then')
	} $else {
		println('24 else')
	}
	$if shape.name + 'y' == 'xy' {
		println('25 then')
	} $else {
		println('25 else')
	}
	$if shape.five - 6 == shape.minus {
		println('26 then')
	} $else {
		println('26 else')
	}
	$if shape.five - 10 == shape.minus {
		println('27 then')
	} $else {
		println('27 else')
	}
}
