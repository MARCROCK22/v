module main

import shape

fn main() {
	$if shape.hidden == 5 {
		println('then')
	} $else {
		println('else')
	}
}
