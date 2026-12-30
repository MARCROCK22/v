module main

import cfg

const n = $if cfg.off { 8 } $else { 4 }

fn main() {
	println(n)
}
