module main

import cfg

fn main() {
	$if cfg.minus == 3 {
		println('then')
	} $else {
		println('else')
	}
}
