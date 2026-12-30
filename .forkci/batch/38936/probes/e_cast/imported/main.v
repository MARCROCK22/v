module main

import shape

fn main() {
	$if shape.casted == 5 {
		println('then')
	} $else {
		println('else')
	}
}
