module main

import shape


fn main() {
	$if custom ? && shape.on {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if !custom ? && shape.on {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.on && custom ? {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.off || custom ? {
		println('3 then')
	} $else {
		println('3 else')
	}
}
