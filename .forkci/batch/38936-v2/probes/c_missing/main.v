module main

import cfg

$if cfg.missing == 3 {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
