module main

import cfg

type Num = int

$if cfg.level == 4 && Num is int {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
