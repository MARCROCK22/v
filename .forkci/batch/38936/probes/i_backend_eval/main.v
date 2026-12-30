module main

import shape


fn main() {
	$if shape.size == 5 {
		println(1)
	}
	$if shape.size == 6 {
		println(2)
	}
}
