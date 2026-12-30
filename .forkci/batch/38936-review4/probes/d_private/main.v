module main

import cfg

fn main() {
	$if cfg.hidden == 5 {
		println('then')
	} $else {
		println('else')
	}
}
