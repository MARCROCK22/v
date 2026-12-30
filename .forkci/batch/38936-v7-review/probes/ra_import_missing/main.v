module main

import cfg

$if cfg.level == 4 {
	import a_module_that_does_not_exist
}

fn main() {
	println('main')
}
