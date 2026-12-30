module main

import cfg

fn main() {
	$if cfg.wide >> 32 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if cfg.wide >> 40 == 0 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.wide >> 32 == 2 {
		println('2 then')
	} $else {
		println('2 else')
	}
}
