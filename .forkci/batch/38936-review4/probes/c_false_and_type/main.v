module main

import cfg

$if cfg.size == 6 && cfg.Num is int {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
