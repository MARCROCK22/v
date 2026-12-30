module main

import lib

struct Ban {}

struct Kick {}

fn main() {
	lib.box(Kick{})
	lib.box(Ban{})
}
