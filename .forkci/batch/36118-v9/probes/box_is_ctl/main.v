module main

import lib

struct Zan {
	n int
}

fn (b Zan) check() string {
	return 'main${b.n}'
}

fn main() {
	println(lib.kinds(Zan{ n: 7 }))
	println(lib.read(Zan{ n: 7 }).n)
	println(lib.name(Zan{ n: 7 }))
}
