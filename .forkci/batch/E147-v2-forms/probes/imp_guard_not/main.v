module main

import cfg

$if !(cfg.level == 5) {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
