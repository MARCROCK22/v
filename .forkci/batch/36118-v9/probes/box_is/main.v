module main

import lib

struct Ban {
	n int
}

fn (b Ban) check() string {
	return 'main${b.n}'
}

fn main() {
	println(lib.kinds(Ban{ n: 7 }))
	println(lib.read(Ban{ n: 7 }).n)
	println(lib.name(Ban{ n: 7 }))
}
