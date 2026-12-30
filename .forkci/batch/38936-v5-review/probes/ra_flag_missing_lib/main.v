module main

import cfg

$if cfg.flags & 2 == 2 {
	#flag -la_library_that_does_not_exist
}

fn main() {
	println('main')
}
