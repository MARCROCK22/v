module main

import cfg


fn main() {
	$if cfg.level & 4 == 4 {
		println('then')
	} $else {
		println('else')
	}
}
