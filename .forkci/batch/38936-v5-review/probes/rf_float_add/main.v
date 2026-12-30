module main

import cfg


fn main() {
	$if cfg.ratio + 0.5 == 2.0 {
		println('then')
	} $else {
		println('else')
	}
}
