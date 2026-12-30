module main

import cfg


fn main() {
	$if cfg.big in [1000000] {
		println('then')
	} $else {
		println('else')
	}
}
