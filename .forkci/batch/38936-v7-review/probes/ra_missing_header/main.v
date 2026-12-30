module main

import cfg

$if cfg.level == 4 {
	#include "a_header_that_does_not_exist.h"
}

fn main() {
	println('main')
}
