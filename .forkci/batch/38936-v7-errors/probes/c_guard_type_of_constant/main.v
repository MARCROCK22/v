module main

import cfg

$if cfg.size is int {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
