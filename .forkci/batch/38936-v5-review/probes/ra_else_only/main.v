module main

import cfg

$if cfg.flags & 4 == 4 {
	const unused_one = 1
} $else {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
