module main

import cfg

$if cfg.off {
	#include "a_header_that_does_not_exist.h"
}

fn main() {
	println('none')
}
