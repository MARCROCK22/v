module main

import cfg


fn main() {
	$if cfg.size - cfg.minus == 10 {
		println('then')
	} $else {
		println('else')
	}
}
