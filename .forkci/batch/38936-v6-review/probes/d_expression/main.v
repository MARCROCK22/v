module main

import cfg

fn main() {
	$if cfg.size + 1 == 6 {
		println('then')
	} $else {
		println('else')
	}
}
