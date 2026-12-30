module main

import cfg

$if cfg.made == 4 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
