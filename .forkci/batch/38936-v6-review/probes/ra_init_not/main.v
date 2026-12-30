module main

import cfg

$if ~cfg.size == 6 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
