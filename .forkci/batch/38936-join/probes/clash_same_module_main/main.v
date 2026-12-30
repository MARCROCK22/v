module main

import shape


fn main() {
	println(own())
	$if shape.Num is int {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.size == 5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.on {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.Num is int && shape.on {
		println('3 then')
	} $else {
		println('3 else')
	}
}
