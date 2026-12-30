module main

import shape


fn main() {
	$if linux {
		println('linux')
	} $else $if shape.size == 5 {
		println('five')
	}
	$if windows && shape.size == 5 {
		println('windows')
	}
}
