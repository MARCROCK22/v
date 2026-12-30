module main

import cfg

const n = $if cfg.off { 8 } $else { 4 }

struct S {
	a [n]int
}

fn main() {
	b := [n]int{}
	println(b.len)
	println(S{}.a.len)
}
