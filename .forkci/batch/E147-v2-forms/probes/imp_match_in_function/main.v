module main

import cfg

fn main() {
	$match cfg.level {
		4 {
			println('four')
		}
		5 {
			println('five')
		}
		$else {
			println('else')
		}
	}
}
