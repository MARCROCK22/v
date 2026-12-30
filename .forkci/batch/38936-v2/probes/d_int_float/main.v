module main

import cfg

fn main() {
	$if cfg.size == 5.0 {
		println('then')
	} $else {
		println('else')
	}
}
