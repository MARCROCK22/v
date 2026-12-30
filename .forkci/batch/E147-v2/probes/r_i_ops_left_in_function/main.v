module main

import cfg

fn main() {
	$if cfg.size % 0 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if cfg.level < 4 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.size << 30 == 0 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if cfg.size << 40 == 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if cfg.big * cfg.big == 0 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if cfg.minus ** 2 == 25 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if cfg.size ** -1 == 0 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if cfg.minus << 1 == -10 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if cfg.minus >>> 1 == 0 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if cfg.ratio / 0 > 1.0 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if cfg.doubled & 2 == 2 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if cfg.level & 4 == 4 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if cfg.made + 1 == 6 {
		println('12 then')
	} $else {
		println('12 else')
	}
}
