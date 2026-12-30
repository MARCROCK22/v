module main

import shape

fn main() {
	$if shape.size in [4, 5] {
		println('then')
	} $else {
		println('else')
	}
}
