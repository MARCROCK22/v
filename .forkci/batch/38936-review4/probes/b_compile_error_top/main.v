module main

import cfg

$if cfg.size != 5 {
	$compile_error('not five')
}

fn main() {
	println('ok')
}
