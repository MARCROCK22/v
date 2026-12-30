module main

import cfg

const late = $if cfg.on { 5 } $else { 6 }

fn main() {
	$if late % 0 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if late << 40 == 0 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if late == 'x' {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if late * 2000000000 == 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
}
