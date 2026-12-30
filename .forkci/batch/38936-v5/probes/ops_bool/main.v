module main

import shape

const own = true

fn main() {
	$if shape.on {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if !shape.on {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.off {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if !shape.off {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.on == true {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.off == true {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.on != shape.off {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if true == shape.on {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if (shape.on) {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if !(shape.on) {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if own == shape.on {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if shape.on && own {
		println('11 then')
	} $else {
		println('11 else')
	}
}
