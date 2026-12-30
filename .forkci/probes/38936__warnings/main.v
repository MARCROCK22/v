module main

import shape


fn main() {
	used := 1
	$if shape.size == 5 {
		println(used)
	}
	other := 2
	$if shape.size == 6 {
		println(other)
	} $else {
		println('else')
	}
}
