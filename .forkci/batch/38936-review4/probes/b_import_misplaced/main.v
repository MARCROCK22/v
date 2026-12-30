module main

import cfg

fn f() int {
	return 1
}

$if cfg.off {
	import os
}

fn main() {
	println(f())
}
