module main

import cfg

const list = [$if cfg.off { 1 } $else { 2 }, 3]!

fn main() {
	println(list)
}
