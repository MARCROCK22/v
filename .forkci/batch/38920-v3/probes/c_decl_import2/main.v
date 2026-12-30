module main

import m
import b.lib

fn main() {
	z := m.Z{}
	println("${z.n} ${z.s} ${int(z.k)} ${z.q.n}")
	println("${lib.size} ${lib.hello()}")
}
