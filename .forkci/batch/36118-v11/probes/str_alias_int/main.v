module main

import lib

type Label = int

fn main() {
	x := Label(7)
	println(lib.text(x).contains('7'))
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.show(x) == '${x}')
}
