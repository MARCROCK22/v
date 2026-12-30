module main

import cfg

fn main() {
	$if later == cfg.size {
		println('then')
	} $else {
		println('else')
	}
}
