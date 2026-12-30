module main

import cfg

$if cfg.missing == 3 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
