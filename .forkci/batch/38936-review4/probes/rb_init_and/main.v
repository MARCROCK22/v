module main

import cfg

$if cfg.flags & 4 == 4 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
