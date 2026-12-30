module main

import cfg


fn main() {
	$if cfg.size ** 2 == 25 {
		println('then')
	} $else {
		println('else')
	}
}
