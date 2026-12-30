module main

import cfg


fn main() {
	$if cfg.off {
		println($env('A_VARIABLE_THAT_IS_NOT_SET'))
	} $else {
		println('none')
	}
}
