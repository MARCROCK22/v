module main

import lib

struct Zed {
	n int
}

type Mid = Zed

type Label = Mid

fn (m Mid) str() string {
	return 'mid ${m.n}'
}

fn main() {
	x := Label(Mid(Zed{ n: 7 }))
	println(lib.text(x).contains('7'))
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.show(x) == '${x}')
}
