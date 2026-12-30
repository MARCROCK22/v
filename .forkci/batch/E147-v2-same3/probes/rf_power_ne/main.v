module main

import cfg


fn main() {
	$if cfg.size ** 2 != 24 {
		println('then')
	} $else {
		println('else')
	}
}
