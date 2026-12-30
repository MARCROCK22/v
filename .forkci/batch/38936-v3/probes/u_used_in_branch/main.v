module main

import shape
import os

const limit = 3

fn helper() int {
	return 1
}

fn main() {
	x := 1
	y := 2
	$if shape.size == 6 {
		println(x)
		println(os.args.len)
		println(helper())
		println(limit)
	} $else $if shape.on {
		println('on')
	} $else {
		println(y)
	}
}
