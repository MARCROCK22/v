module main

import cfg

$match cfg.level {
	4 {
		fn name() string {
			return 'four'
		}
	}
	5 {
		fn name() string {
			return 'five'
		}
	}
	$else {
		fn name() string {
			return 'else'
		}
	}
}

fn main() {
	println(name())
}
