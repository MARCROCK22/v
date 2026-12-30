module main

import cfg

struct S {
	n int = $if cfg.off { 1 } $else { 2 }
}

fn main() {
	println(S{}.n)
}
