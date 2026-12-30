module main

import cfg

$if cfg.level == 5 {
	const chosen = 'then'
} $else {
	const chosen = 'else'
}

fn main() {
	println(chosen)
}
