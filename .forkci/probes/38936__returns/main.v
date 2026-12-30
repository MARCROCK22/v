module main

import shape

fn both(n int) int {
	$if shape.size == 5 {
		return n + 10
	} $else {
		return n
	}
}

fn early(n int) int {
	$if shape.on {
		if n == 2 {
			return 12
		}
	}
	return 0
}

fn result(n int) !int {
	$if shape.off {
		return error('off')
	} $else {
		if n < 0 {
			return error('negative')
		}
	}
	return n
}

fn main() {
	println(both(1))
	println(early(2))
	println(result(1) or { 0 })
	println(result(-1) or { -9 })
}
