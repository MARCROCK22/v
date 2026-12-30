module main

import shape
import a.shape as inner


fn main() {
	$if inner.size == 7 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.size == 5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if inner.name == 'nested' {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.on {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if inner.on {
		println('4 then')
	} $else {
		println('4 else')
	}
}
