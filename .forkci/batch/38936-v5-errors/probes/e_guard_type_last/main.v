module main

import cfg

$if cfg.size == 5 && cfg.Num is string {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
