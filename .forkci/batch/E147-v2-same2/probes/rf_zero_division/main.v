module main

import cfg


fn main() {
	$if cfg.size % 0 == 0 {
		println('then')
	} $else {
		println('else')
	}
}
