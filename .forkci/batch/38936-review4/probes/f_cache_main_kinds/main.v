module main

import cfg
import use

fn main() {
	println(use.f())
	$if cfg.size == 5 {
		print('t')
	} $else {
		print('f')
	}
	$if cfg.on {
		print('t')
	} $else {
		print('f')
	}
	$if cfg.off {
		print('t')
	} $else {
		print('f')
	}
	$if cfg.name == 'x' {
		print('t')
	} $else {
		print('f')
	}
	$if cfg.ratio == 1.5 {
		print('t')
	} $else {
		print('f')
	}
	$if cfg.ratio < 1.2 {
		print('t')
	} $else {
		print('f')
	}
	$if cfg.letter == `a` {
		print('t')
	} $else {
		print('f')
	}
	println('')
}
