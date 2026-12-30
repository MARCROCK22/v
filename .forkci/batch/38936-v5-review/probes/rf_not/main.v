module main

import cfg


fn main() {
	$if ~cfg.size == -6 {
		println('then')
	} $else {
		println('else')
	}
}
