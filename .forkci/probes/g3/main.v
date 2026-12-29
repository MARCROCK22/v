module main

import lib

struct St {
	n int
}

type Al = St

struct Holder {
	f Al
}

fn main() {
	println(lib.tests(Al(St{ n: 1 })))
}
