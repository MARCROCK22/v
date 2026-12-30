module sites

import shape

pub fn run[T]() {
	$if shape.Num is int {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.Num !is int {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.size == 5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.on {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if !shape.on {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.name == 'x' {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.name.len == 1 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.size == 5 && shape.Num is int {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if T is int && shape.size == 5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.Text is string || shape.off {
		println('9 then')
	} $else {
		println('9 else')
	}
}

pub fn plain() {
	$if shape.Num is int {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.Num !is int {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.size == 5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.on {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if !shape.on {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.name == 'x' {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.name.len == 1 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.size == 5 && shape.Num is int {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if int is int && shape.size == 5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.Text is string || shape.off {
		println('9 then')
	} $else {
		println('9 else')
	}
}
