module main

import cfg


fn main() {
	$if cfg.level == 5 {
		println('then')
	} $else {
		println('else')
	}
}
