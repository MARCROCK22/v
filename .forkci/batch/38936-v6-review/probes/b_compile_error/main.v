module main

import cfg


fn main() {
	$if cfg.size != 5 {
		$compile_error('not five')
	}
	println('ok')
}
