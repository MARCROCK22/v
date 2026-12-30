module main

import shape


fn main() {
	$if shape.minus == -5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.minus == 5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.minus != -5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.minus < 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.minus > -6 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.minus >= -5 && shape.on {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if -5 == shape.minus {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.size == -5 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.size != -5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.size > -5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.size == - 5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if (shape.size == -5) {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if !(shape.size == -5) {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if shape.neg_ratio == -1.5 {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if shape.neg_ratio < 0 {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if shape.neg_ratio > -1.25 {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if shape.ratio == -1.5 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if shape.big_ratio == 1e3 {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if shape.big_ratio == 1000 {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if shape.big_ratio < 999.5 {
		println('19 then')
	} $else {
		println('19 else')
	}
}
