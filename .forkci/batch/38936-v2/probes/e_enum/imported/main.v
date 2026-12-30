module main

import shape

fn main() {
	$if shape.mode == shape.Kind.red {
		println('then')
	} $else {
		println('else')
	}
}
