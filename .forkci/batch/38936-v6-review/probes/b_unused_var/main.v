module main

import cfg


fn main() {
	$if cfg.off {
		x := 1
	} $else {
		println('else')
	}
}
