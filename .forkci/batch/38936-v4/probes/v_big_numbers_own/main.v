module main

const mask = 0xffffffffffffffff

fn main() {
	$if mask == 0xffffffffffffffff {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if mask == 0xfffffffffffffffe {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if mask > 9223372036854775807 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if mask == 9223372036854775807 {
		println('3 then')
	} $else {
		println('3 else')
	}
}
