module main

import shape

fn main() {
	$if shape.size is int {
		println('then')
	} $else {
		println('else')
	}
}
