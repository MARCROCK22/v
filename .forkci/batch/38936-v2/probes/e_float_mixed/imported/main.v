module main

import shape

fn main() {
	$if shape.ratio > shape.size {
		println('then')
	} $else {
		println('else')
	}
}
