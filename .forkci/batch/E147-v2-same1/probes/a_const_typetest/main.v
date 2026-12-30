module main

import cfg

const n = $if cfg.Num is int { 8 } $else { 4 }

fn main() {
	println(n)
}
