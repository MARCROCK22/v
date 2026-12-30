module main

import lib

struct Ban {
	n int
}

fn (b Ban) str() string {
	return 'own n: 7'
}

fn main() {
	println(lib.show(Ban{ n: 7 }).contains('n: 7'))
}
