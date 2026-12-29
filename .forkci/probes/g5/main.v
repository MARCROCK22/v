module main

import lib

struct St {
	n int
}

type Fa = St
type Al = int

struct Holder {
	f Al
}

fn main() {
	println(lib.tests(Fa(St{ n: 1 })))
}
