module main

import cfg


fn main() {
	$if cfg.off {
		unsafe {
			asm arm64 {
				mov x0, x0
			}
		}
	} $else {
		println('none')
	}
}
