module main

import re

const nr = 2

struct Mine {
	a [nr]int
	r re.Arr
}

fn main() {
	println(re.use())
	println(int(re.Kind.b))
	println(Mine{}.a.len)
	println(Mine{}.r.a.len)
	println(re.Arr{})
	println(re.sized())
	x := re.sized()
	mut y := [x, x]
	y[0][1] = 9
	println(y)
}
