module main

import cfg

$if linux {
	$if cfg.level == 4 {
		fn init() {
			println('init')
		}
	}
}

fn main() {
	println('main')
}
