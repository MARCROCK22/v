module main

import cfg

fn twice(n int) int {
	return n * 2
}

const n = twice($if cfg.off { 1 } $else { 2 })

fn main() {
	println(n)
}
