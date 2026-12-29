module main

import re

const nr = 2

struct M {
	a [nr]int
	r re.A
}

fn main() {
	println(re.use())
	println(int(re.K.b))
	println(M{}.a.len)
	println(M{}.r.a.len)
	println(re.A{})
	println(re.sized())
	x := re.sized()
	mut y := [x, x]
	y[0][1] = 9
	println(y)
}
