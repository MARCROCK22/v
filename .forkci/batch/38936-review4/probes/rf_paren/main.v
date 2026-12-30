module main

import cfg


fn main() {
	$if (cfg.size + 1) * 2 == 12 {
		println('then')
	} $else {
		println('else')
	}
}
