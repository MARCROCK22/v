module main

import cfg


fn main() {
	$if 'a - b' == 'a - b' && cfg.size == 5 {
		println('then')
	} $else {
		println('else')
	}
}
