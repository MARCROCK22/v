module main

import os

$if my_size == 6 {
	fn f() string {
		return os.args[0]
	}
} $else {
	fn f() string {
		return 'f'
	}
}

const my_size = 5
const my_on = true
const my_name = 'x'
const my_minus = -5

fn main() {
	println(f())
}
