module main

import cfg


fn main() {
	$if cfg.ratio * 2 < 4 {
		println('then')
	} $else {
		println('else')
	}
}
