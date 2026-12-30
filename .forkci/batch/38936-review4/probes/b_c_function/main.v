module main

import cfg

fn C.a_function_that_does_not_exist() int

fn main() {
	$if cfg.off {
		println(C.a_function_that_does_not_exist())
	} $else {
		println('none')
	}
}
