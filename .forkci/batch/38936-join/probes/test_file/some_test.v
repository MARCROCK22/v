module main

import shape

fn test_condition() {
	mut n := 0
	$if shape.size == 5 && shape.on {
		n = 1
	}
	assert n == 1
}
