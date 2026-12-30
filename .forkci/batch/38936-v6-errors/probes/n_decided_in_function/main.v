module main

import cfg

fn main() {
	$if cfg.flags & 4 == 4 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if cfg.flags & 2 == 2 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.size << 1 == 10 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if cfg.size >> 1 == 2 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if cfg.flags & 4 > 3 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if 1 + 2 * cfg.size == 11 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if 12 / cfg.size / 2 == 1 {
		println('6 then')
	} $else {
		println('6 else')
	}
}
