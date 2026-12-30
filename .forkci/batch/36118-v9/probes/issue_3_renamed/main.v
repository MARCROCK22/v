module main

import lib

struct Kick2 {
	n int
}

struct Parent {
	child Kick2
}

fn main() {
	println(lib.guards(Parent{}))
}
