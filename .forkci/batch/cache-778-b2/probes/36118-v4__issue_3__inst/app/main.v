module main

import lib

struct Ban {
	n int
}

struct Parent {
	child Ban
}

fn main() {
	println(lib.guards(Parent{}))
}
