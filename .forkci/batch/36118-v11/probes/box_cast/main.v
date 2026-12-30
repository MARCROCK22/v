module main

import lib

struct Ban {
	n int
}

fn (b Ban) check() string {
	return 'main${b.n}'
}

fn main() {
	println(lib.run(Ban{ n: 7 }).map(it.n))
}
