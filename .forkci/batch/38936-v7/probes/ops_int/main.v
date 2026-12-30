module main

import shape

const own = 5

fn main() {
	$if shape.size == 5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.size == 6 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.size != 5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.size != 6 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.size < 5 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.size < 6 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.size <= 5 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.size <= 4 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.size > 4 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.size > 5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.size >= 5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if shape.size >= 6 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if 5 == shape.size {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if 4 < shape.size {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if 5 >= shape.size {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if 6 <= shape.size {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if shape.zero == 0 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if shape.size == shape.size {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if shape.size > shape.zero {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if shape.size == shape.zero {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if (shape.size) == 5 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if shape.size==5 {
		println('21 then')
	} $else {
		println('21 else')
	}
	$if own == shape.size {
		println('22 then')
	} $else {
		println('22 else')
	}
	$if shape.size == own {
		println('23 then')
	} $else {
		println('23 else')
	}
	$if own < shape.size {
		println('24 then')
	} $else {
		println('24 else')
	}
}
