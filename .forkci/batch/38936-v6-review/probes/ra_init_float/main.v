module main

import cfg

$if cfg.ratio * 2 == 4 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
