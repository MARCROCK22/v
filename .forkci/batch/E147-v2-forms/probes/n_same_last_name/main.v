module main

import config
import a.config as inner

$if config.size == 5 {
	fn outer_name() string {
		return 'outer'
	}
}

$if inner.size == 7 {
	fn inner_name() string {
		return 'inner'
	}
}

fn main() {
	$if config.size == 7 || inner.size == 5 {
		println('wrong')
	}
	println(outer_name() + ' ' + inner_name())
}
