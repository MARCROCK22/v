module main

import shape


fn main() {
	$if shape.hex == 16 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.hex == 0x10 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.big == 1000000 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.big > 999_999 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.size == 0b101 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.size == 0o5 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.size == 05 {
		println('6 then')
	} $else {
		println('6 else')
	}
}
