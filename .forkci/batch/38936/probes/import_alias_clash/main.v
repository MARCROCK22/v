module main

import shape as sh

const shape = 3

fn main() {
	$if sh.size == 5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if sh.Num is int {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape == 3 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape != 3 || sh.on {
		println('3 then')
	} $else {
		println('3 else')
	}
}
