module main

import dep

fn main() {
	$if dep.minus == -5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if dep.minus < 0 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if dep.minus + 6 == 1 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if dep.ratio > 1.0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if dep.name + 'y' == 'xy' {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if dep.minus == 5 {
		println('5 then')
	} $else {
		println('5 else')
	}
}
