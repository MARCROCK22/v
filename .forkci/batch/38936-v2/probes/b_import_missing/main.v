module main

import cfg

$if cfg.off {
	import a_module_that_does_not_exist
}

fn main() {
	println('none')
}
