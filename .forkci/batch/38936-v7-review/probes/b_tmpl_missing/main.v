module main

import cfg


fn main() {
	$if cfg.off {
		println($tmpl('missing.txt'))
	} $else {
		println('none')
	}
}
