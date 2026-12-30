module main

import a.shape as inner
import shape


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
	$if inner.size == shape.size {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if inner.size > shape.size {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if inner.name == 'nested' {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.name == 'x' {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if inner.on {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.on {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if inner.Num is string {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.Num is int {
		println('9 then')
	} $else {
		println('9 else')
	}
}
