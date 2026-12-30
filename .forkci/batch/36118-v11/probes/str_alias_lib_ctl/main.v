module main

import lib

struct Zed {
	n int
}

type Zlabel = Zed

fn main() {
	x := Zlabel(Zed{ n: 7 })
	println(lib.text(x).contains('n: 7'))
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.show(x) == '${x}')
}
