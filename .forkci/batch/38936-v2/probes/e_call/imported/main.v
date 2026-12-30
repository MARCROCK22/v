module main

import shape

fn main() {
	$if shape.five() == 5 {
		println('then')
	} $else {
		println('else')
	}
}
