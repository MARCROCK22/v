module main

import shape

const own = 5

fn main() {
	$if own == 5 {
		println('own')
	}
	$if shape.size == 5 {
		println('imported')
	}
}
