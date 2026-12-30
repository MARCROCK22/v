module main

import cfg

$if cfg.on && linux {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
