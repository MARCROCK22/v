module main

import cfg

$if cfg.level == 4 {
	$compile_error('four')
}

fn main() {
	println('main')
}
