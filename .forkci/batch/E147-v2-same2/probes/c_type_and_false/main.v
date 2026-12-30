module main

import cfg

$if cfg.Num is int && cfg.size == 6 {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
