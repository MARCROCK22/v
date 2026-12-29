module main

import lib

struct Fr {
	n int
}

type Al = Fr

struct Holder {
	f Al
}

fn main() {
	println(lib.tests(Al(Fr{ n: 1 })))
}
