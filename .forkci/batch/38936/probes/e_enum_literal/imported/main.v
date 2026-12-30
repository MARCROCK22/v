module main

import shape

fn main() {
	$if shape.Kind.red == shape.Kind.red {
		println('then')
	} $else {
		println('else')
	}
}
