module main

import shape

const own = 5

fn main() {
	$if shape.size == 5 && shape.on {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.size == 5 && shape.off {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.size == 6 || shape.on {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.size == 6 || shape.off {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if !(shape.size == 5) {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if !(shape.size == 6 || shape.off) {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.size == 5 && shape.name == 'x' && shape.on {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.size == 6 || shape.name == 'y' || shape.on {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.size == 6 && shape.on || shape.size == 5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.size == 5 || shape.off && shape.off {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if (shape.off || shape.on) && (shape.size > 6 || shape.size < 6) {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if linux && shape.size == 5 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if windows && shape.size == 5 {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if windows || shape.size == 5 {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if shape.size == 5 && linux {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if shape.size == 5 || windows {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if !windows && !shape.off {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if custom ? && shape.on {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if !custom ? && shape.on {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if shape.on && custom ? {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if own == 5 && shape.size == 5 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if own == 6 || shape.size == 5 {
		println('21 then')
	} $else {
		println('21 else')
	}
	$if own == 5 && shape.size == 6 {
		println('22 then')
	} $else {
		println('22 else')
	}
	$if own == 5 || shape.size == 6 {
		println('23 then')
	} $else {
		println('23 else')
	}
	$if @MOD == 'main' && shape.on {
		println('24 then')
	} $else {
		println('24 else')
	}
}
