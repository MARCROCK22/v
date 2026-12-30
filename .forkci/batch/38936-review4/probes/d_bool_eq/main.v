module main

import cfg

fn main() {
	$if cfg.on == true {
		println('then')
	} $else {
		println('else')
	}
}
