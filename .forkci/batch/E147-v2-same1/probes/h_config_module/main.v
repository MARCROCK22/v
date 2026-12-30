module main

import conf

fn main() {
	$if conf.debug {
		print('t')
	} $else {
		print('f')
	}
	$if conf.level == 3 {
		print('t')
	} $else {
		print('f')
	}
	$if conf.level > 5 {
		print('t')
	} $else {
		print('f')
	}
	$if conf.label == 'none' {
		print('t')
	} $else {
		print('f')
	}
	$if conf.is_windows {
		print('t')
	} $else {
		print('f')
	}
	$if conf.alias == 3 {
		print('t')
	} $else {
		print('f')
	}
	println('')
}
