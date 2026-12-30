module main

import lib

struct Zan {
	n int
}

fn (b Zan) str() string {
	return 'own'
}

fn main() {
	println(lib.shown(Zan{ n: 7 }))
}
