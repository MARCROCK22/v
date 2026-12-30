module main

import other

fn div(limit int) int {
	return 10 / limit + 10 % limit
}

fn main() {
	println(div(3))
	println(other.get())
}
