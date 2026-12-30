module main

import cfg


fn main() {
	$if cfg.ratio * 2 == 3.0 {
		println('then')
	} $else {
		println('else')
	}
}
