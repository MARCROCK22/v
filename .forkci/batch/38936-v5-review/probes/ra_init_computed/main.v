module main

import cfg

$if cfg.doubled == 11 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
