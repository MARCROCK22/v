module main

import m

struct H {
	Run fn (int) int @[required]
}

fn tw(n int) int {
	return n * 2
}

fn main() {
	c := H{ Run: tw }
	println((c).Run(4))
}
