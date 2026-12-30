module main

import cfg

const n = $if cfg.size == 6 { 'six' } $else { 'other' }

fn main() {
	println(n)
}
