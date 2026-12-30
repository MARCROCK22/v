module main

import lib

struct Zed {
	n int
}

type Zmid = Zed

type Zlabel = Zmid

fn (m Zmid) str() string {
	return 'mid ${m.n}'
}

fn main() {
	x := Zlabel(Zmid(Zed{ n: 7 }))
	println(lib.text(x).contains('7'))
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.show(x) == '${x}')
}
