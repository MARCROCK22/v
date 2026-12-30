module main

import cfg


fn main() {
	$if cfg.hex | 1 == 17 {
		println('then')
	} $else {
		println('else')
	}
}
