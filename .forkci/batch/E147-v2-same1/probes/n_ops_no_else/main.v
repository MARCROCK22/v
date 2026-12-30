module main

import cfg

$if cfg.flags & 2 == 2 {
	fn init() {
		println('wrong 0')
	}
}

$if cfg.size << 1 == 11 {
	fn init() {
		println('wrong 1')
	}
}

$if cfg.size ** 2 == 24 {
	fn init() {
		println('wrong 2')
	}
}

$if ~cfg.size == 6 {
	fn init() {
		println('wrong 3')
	}
}

$if cfg.ratio * 2 == 4.0 {
	fn init() {
		println('wrong 4')
	}
}

$if cfg.ratio + 0.5 < 1.0 {
	fn init() {
		println('wrong 5')
	}
}

fn main() {
	println('main')
}
