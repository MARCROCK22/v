module main

import shape

fn main() {
	$if shape.size {
		println('then')
	} $else {
		println('else')
	}
}
