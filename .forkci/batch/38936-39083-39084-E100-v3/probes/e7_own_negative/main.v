module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

fn main() {
	$if low % 0 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if low / 0 == 0 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if low >>> 1 == 0 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if low << 31 == 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if low << 40 == 0 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if low * 2000000000 == 0 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if ratio / 0 > 1.0 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if low == 'x' {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if low == true {
		println('8 then')
	} $else {
		println('8 else')
	}
}
