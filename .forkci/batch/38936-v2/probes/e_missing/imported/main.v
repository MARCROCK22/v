module main

import shape

fn main() {
	$if shape.missing == 5 {
		println('then')
	} $else {
		println('else')
	}
}
