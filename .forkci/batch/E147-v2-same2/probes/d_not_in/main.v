module main

import cfg

fn main() {
	$if cfg.name !in ['x', 'y'] {
		println('then')
	} $else {
		println('else')
	}
}
