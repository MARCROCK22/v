module main

import shape


fn main() {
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
	$if shape.Num is string {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.Text is string {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.Num is int && shape.size == 5 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.size == 5 && shape.Num is int {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.size == 6 && shape.Num is int {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.Num is string || shape.size == 5 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.Num is int && shape.size == 6 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.Box is $struct {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.Kind is $enum {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if shape.Kind is $enum && shape.on {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if shape.Num is $int {
		println('12 then')
	} $else {
		println('12 else')
	}
}
