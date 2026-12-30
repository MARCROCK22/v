module main

import cfg


fn main() {
	$if cfg.flags & 4 > 3 {
		println('then')
	} $else {
		println('else')
	}
}
