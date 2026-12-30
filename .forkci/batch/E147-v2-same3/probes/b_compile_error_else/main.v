module main

import cfg


fn main() {
	$if cfg.size < 3 {
		$compile_error('too small')
	} $else {
		println('ok')
	}
}
