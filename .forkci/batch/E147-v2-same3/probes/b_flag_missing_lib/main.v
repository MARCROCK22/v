module main

import cfg

$if cfg.off {
	#flag -la_library_that_does_not_exist
}

fn main() {
	println('none')
}
