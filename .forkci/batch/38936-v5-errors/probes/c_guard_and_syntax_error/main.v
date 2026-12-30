module main

import cfg

$if cfg.level == 4 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}

fn broken() {
	x := 
}
