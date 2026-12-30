module main

import lib

struct Zed {
	n int
}

type Zlabel = Zed

fn (l Zlabel) str() string {
	return 'main ${l.n}'
}

fn main() {
	x := Zlabel(Zed{ n: 7 })
	println(lib.text(x).contains('main 7'))
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.show(x) == '${x}')
}
