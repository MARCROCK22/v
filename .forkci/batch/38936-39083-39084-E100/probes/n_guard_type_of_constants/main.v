module main

import cfg

$if cfg.level is u8 && cfg.size !is string {
	const chosen = 'then'
}

fn main() {
	println(chosen)
	$if cfg.level is u8 && cfg.size == 5 {
		println('in a function')
	}
}
