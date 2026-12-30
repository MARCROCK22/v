module main

import shape

fn main() {
	$if shape.size == 'x' {
		println('then')
	} $else {
		println('else')
	}
}
