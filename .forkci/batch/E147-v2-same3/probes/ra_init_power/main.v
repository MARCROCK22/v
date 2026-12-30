module main

import cfg

$if cfg.size ** 2 == 24 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
