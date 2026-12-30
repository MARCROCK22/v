module main

import lib

struct Kick2 {}

struct Kick {}

fn main() {
	lib.box(Kick{})
	lib.box(Kick2{})
}
