module main

import cfg

fn main() {
	$if cfg.sum == '23' {
		println('then')
	} $else {
		println('else')
	}
}
