module main

import cfg

fn main() {
	$if cfg.size in [4, 5] {
		println('then')
	} $else {
		println('else')
	}
}
