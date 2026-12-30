module main

import cfg
import os


fn main() {
	$if cfg.off {
		println(os.args)
	} $else {
		println('none')
	}
}
