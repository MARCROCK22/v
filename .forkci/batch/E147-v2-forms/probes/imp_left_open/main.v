module main

import cfg

fn main() {
	$if cfg.u8v + 251 == 0 {
		println('then')
	}
	$if cfg.u8v - 6 == 255 {
		println('then')
	}
	$if ~cfg.u8v == 250 {
		println('then')
	}
	$if cfg.u8v * 52 == 4 {
		println('then')
	}
	$if cfg.u8v << 6 == 64 {
		println('then')
	}
	$if cfg.made == 5 {
		println('then')
	}
	$if cfg.aliased == 5 {
		println('then')
	}
	$if cfg.rune_of == 97 {
		println('then')
	}
	$if cfg.level == 1 {
		println('then')
	}
	$if cfg.single == 1.5 {
		println('then')
	}
	$if cfg.i64v + 1 == 5000000001 {
		println('then')
	}
	$if cfg.cut == 5 {
		println('then')
	}
	println('main')
}
