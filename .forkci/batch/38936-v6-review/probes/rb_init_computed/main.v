module main

import cfg

$if cfg.doubled == 10 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
