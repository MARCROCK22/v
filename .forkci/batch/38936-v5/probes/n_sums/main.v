module main

import shape


fn main() {
	$if shape.sum == 12 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if shape.sum == 57 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.long_sum == 6 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.long_sum < 7 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.joined == 'ab' {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.size + 1 == 6 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.size + 1 != 6 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.name + 'y' == 'xy' {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if 6 == shape.size + 1 {
		println('8 then')
	} $else {
		println('8 else')
	}
}
