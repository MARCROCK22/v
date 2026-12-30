module main

import cfg

__global g = $if cfg.off { 1 } $else { 2 }

fn main() {
	println(g)
}
