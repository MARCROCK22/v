module main

import cfg

fn main() {
	$if cfg.sum < 6 {
		println('then')
	} $else {
		println('else')
	}
}
