module main

import dep

fn main() {
	$if dep.mask == 0xffffffffffffffff {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if dep.mask == 0xfffffffffffffffe {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if dep.mask > 9223372036854775807 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if dep.mask == 9223372036854775807 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if dep.mask == 18446744073709551615 {
		println('4 then')
	} $else {
		println('4 else')
	}
}
