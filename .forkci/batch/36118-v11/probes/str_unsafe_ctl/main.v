module main

import lib

struct Zan {
	n int
}

@[unsafe]
fn (b Zan) str() string {
	return 'main ${b.n}'
}

fn main() {
	x := Zan{ n: 7 }
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.text(x).contains('main'))
}
