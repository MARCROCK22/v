module main

import cfg

const low = -5

fn main() {
	$if cfg.size in ['x'] {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if low in ['x'] {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.made in [5] {
		println('2 then')
	} $else {
		println('2 else')
	}
}
