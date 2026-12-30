module main

import shape


fn main() {
	$if shape.size == 5 && linux {
		println(1)
	}
	$if windows || shape.on {
		println(2)
	}
}
