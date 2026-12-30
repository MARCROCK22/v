module main

import cfg


fn main() {
	$if -cfg.minus == 5 {
		println('then')
	} $else {
		println('else')
	}
}
