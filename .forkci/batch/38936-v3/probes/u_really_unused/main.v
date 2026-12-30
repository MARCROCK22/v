module main

import shape


fn main() {
	$if shape.size == 5 {
		q := 1
		println('then')
	} $else {
		r := 2
	}
}
