module main

import shape


fn main() {
	$if shape.size == 6 {
		println(does_not_exist(3))
		x := undefined_name
	} $else {
		println('else')
	}
	$if shape.size == 5 {
		println('then')
	} $else {
		a_missing_function()
	}
	$if !shape.on {
		println(shape.no_such_constant)
	}
}
