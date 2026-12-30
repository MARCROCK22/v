module main

import cfg

$if cfg.Num is string && cfg.size == 5 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
