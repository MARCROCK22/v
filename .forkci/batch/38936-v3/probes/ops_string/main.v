module main

import shape

const own = 'x'

fn main() {
	$if shape.name == 'x' {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.name != 'x' {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.name == 'y' {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if 'x' == shape.name {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.name < 'y' {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.name >= 'y' {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.name == "x" {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.empty == '' {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.name in ['w', 'x'] {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.name !in ['w', 'x'] {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.path.contains(' is ') {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if shape.path == 'a/b is c' {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if shape.path != 'a/b is c' {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if shape.path.starts_with('a/') {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if shape.path.ends_with('/') {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if shape.path.len == 8 {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if shape.name.len > 1 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if shape.path[0..1] == 'a' {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if shape.name + 'y' == 'xy' {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if shape.name.to_upper() == 'X' {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if own == shape.name {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if 'b' in shape.path {
		println('21 then')
	} $else {
		println('21 else')
	}
}
