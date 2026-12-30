module main

import cfg

const own = $if cfg.on { 5 } $else { 6 }

$if own == 5 && cfg.Num is string {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
