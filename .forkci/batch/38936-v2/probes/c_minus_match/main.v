module main

import cfg

fn main() {
	$match cfg.minus {
		3 {
			println('then')
		}
		$else {
			println('else')
		}
	}
}
