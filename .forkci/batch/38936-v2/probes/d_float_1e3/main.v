module main

import cfg

fn main() {
	$if cfg.ratio < 1e3 {
		println('then')
	} $else {
		println('else')
	}
}
