module main

import a.b.c.shape as deep


fn main() {
	$if deep.size == 7 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if deep.name == 'nested' && deep.size < 8 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if deep.Num is string {
		println('2 then')
	} $else {
		println('2 else')
	}
}
