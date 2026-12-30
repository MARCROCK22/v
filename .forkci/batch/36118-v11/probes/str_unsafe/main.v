module main

import lib

struct Ban {
	n int
}

@[unsafe]
fn (b Ban) str() string {
	return 'main ${b.n}'
}

fn main() {
	x := Ban{ n: 7 }
	println(lib.text(x) == '${lib.Anything(x)}')
	println(lib.text(x).contains('main'))
}
