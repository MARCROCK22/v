module main

import os

const limit = 3

fn helper() int {
	return 1
}

const my_size = 5
const my_on = true
const my_name = 'x'
const my_minus = -5

fn main() {
	x := 1
	y := 2
	$if my_size == 6 {
		println(x)
		println(os.args.len)
		println(helper())
		println(limit)
	} $else $if my_on {
		println('on')
	} $else {
		println(y)
	}
}
