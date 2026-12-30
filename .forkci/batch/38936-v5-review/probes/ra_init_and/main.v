module main

import cfg

$if cfg.flags & 2 == 2 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
