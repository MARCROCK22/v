module main

import cfg

$if cfg.size == 6 {
	const chosen = 1
} $else $if cfg.level == 4 {
	const chosen = 2
} $else {
	const chosen = 3
}

fn main() {
	println(chosen)
}
