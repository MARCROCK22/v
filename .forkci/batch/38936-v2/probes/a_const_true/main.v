module main

import cfg

const n = $if cfg.on { 8 } $else { 4 }

fn main() {
	println(n)
}
