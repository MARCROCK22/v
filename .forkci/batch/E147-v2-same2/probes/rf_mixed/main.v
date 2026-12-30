module main

import cfg


fn main() {
	$if cfg.size + cfg.ratio > 6 {
		println('then')
	} $else {
		println('else')
	}
}
