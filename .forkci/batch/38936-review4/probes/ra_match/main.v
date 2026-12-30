module main

import cfg

$match cfg.level {
	4 {
		fn init() {
			println('init')
		}
	}
	$else {}
}

fn main() {
	println('main')
}
