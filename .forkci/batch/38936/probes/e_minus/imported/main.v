module main

import shape

fn main() {
	$if shape.minus == -5 {
		println('then')
	} $else {
		println('else')
	}
}
