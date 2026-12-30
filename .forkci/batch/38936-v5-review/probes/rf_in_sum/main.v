module main

import cfg


fn main() {
	$if cfg.size + 1 in [6, 7] {
		println('then')
	} $else {
		println('else')
	}
}
