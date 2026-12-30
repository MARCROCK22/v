module main

import cfg

fn main() {
	$if cfg.on.foo {
		println('then')
	} $else {
		println('else')
	}
}
