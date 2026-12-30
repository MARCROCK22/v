module main

import cfg


fn main() {
	$if cfg.flags & 4 == 4 {
		println('then')
	} $else {
		println('else')
	}
}
