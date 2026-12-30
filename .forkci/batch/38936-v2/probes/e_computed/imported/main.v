module main

import shape

fn main() {
	$if shape.doubled == 10 {
		println('then')
	} $else {
		println('else')
	}
}
