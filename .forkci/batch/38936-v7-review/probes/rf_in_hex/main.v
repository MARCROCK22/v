module main

import cfg


fn main() {
	$if cfg.hex in [16, 17] {
		println('then')
	} $else {
		println('else')
	}
}
