module main

import cfg

$if cfg.size << 1 == 11 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
