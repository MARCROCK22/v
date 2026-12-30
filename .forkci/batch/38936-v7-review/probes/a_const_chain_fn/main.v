module main

import cfg

const n = $if cfg.off { 1 } $else { 2 }

fn main() {
	$if n == 2 {
		println('two')
	} $else {
		println('other')
	}
}
