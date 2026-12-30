module main

import lib

struct Zan {
	n int
}

fn (b Zan) check() string {
	return 'main${b.n}'
}

fn main() {
	println(lib.run(Zan{ n: 7 }).map(it.n))
}
