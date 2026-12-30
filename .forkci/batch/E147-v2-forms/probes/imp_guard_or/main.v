module main

import cfg

$if cfg.level == 4 || cfg.doubled == 10 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
