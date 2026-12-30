module main

import a.shape


fn main() {
	$if shape.size == 7 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.Num is string {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.name == 'nested' {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.on {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if !shape.on && shape.size > 6 {
		println('4 then')
	} $else {
		println('4 else')
	}
}
