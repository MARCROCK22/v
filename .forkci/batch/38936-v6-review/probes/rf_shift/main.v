module main

import cfg


fn main() {
	$if cfg.size << 1 == 10 {
		println('then')
	} $else {
		println('else')
	}
}
