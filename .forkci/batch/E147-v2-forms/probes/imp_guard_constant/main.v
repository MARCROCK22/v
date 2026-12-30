module main

import cfg

$if cfg.level == 4 {
	const width = u8(1)
} $else {
	const width = u8(2)
}

$if width == 1 {
	fn init() {
		println('init')
	}
}

fn main() {
	$if width == 2 {
		println('two')
	}
	println(width)
}
