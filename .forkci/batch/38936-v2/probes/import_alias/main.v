module main

import shape as sh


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
	$if sh.name == 'x' && sh.on {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if sh.size == 6 {
		println('3 then')
	} $else {
		println('3 else')
	}
}
