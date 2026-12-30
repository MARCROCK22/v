module main

import shape

fn main() {
	$if shape.ratio > 1.0 {
		println('then')
	} $else {
		println('else')
	}
}
