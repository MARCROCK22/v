module main

import lib

type Zlabel = int

fn main() {
	x := Zlabel(7)
	println(lib.text(x).contains('7'))
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.show(x) == '${x}')
}
