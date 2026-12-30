module main

import cfg

const n = $if cfg.off { 1 } $else { 2 }

$if n == 2 {
	const m = 20
} $else {
	const m = 10
}

fn main() {
	println(m)
}
