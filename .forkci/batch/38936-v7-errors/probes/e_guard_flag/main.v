module main

import cfg

$if cfg.level == 4 {
	#flag -la_library_that_does_not_exist
}

fn main() {
	println('main')
}
