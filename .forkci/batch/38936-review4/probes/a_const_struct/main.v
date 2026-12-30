module main

import cfg

struct S {
	n int
}

const s = S{
	n: $if cfg.off { 1 } $else { 2 }
}

fn main() {
	println(s.n)
}
