module main

import cfg

fn main() {
	$if cfg.size == 'x' {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if cfg.name == 5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if cfg.on == 1 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if cfg.size << 30 == 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if cfg.size << 40 == 0 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if cfg.minus >>> 1 == 0 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if cfg.size % 0 == 1 {
		println('6 then')
	} $else {
		println('6 else')
	}
}
