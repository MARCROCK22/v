module main

import lib

struct Zan {
	n int
}

fn (b Zan) str() string {
	return 'own n: 7'
}

fn main() {
	println(lib.show(Zan{ n: 7 }).contains('n: 7'))
}
