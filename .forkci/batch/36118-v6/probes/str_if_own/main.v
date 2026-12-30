module main

import lib

struct Ban {
	n int
}

fn (b Ban) str() string {
	return 'own'
}

fn main() {
	println(lib.shown(Ban{ n: 7 }))
}
