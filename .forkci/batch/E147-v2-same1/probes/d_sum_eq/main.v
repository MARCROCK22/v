module main

import cfg

fn main() {
	$if cfg.sum == 5 {
		println('then')
	} $else {
		println('else')
	}
}
