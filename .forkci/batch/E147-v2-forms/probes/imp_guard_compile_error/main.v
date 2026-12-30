module main

import cfg

$if cfg.level == 5 {
	$compile_error('five')
}

fn main() {
	println('main')
}
