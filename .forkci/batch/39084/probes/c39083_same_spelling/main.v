const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const size = 5
const sum = 2 + 3
const low = -0x5
const text = '0x10'

fn main() {
	$if mask == 0x10 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if mask == 0x11 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if mask != 0x11 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if ratio == 1.5 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if limit > 999_999 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if limit == 1_000_000 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if size == 5 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if size == 6 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if text == '0x10' {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if text != '16' {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if text == '16' {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if text == '0X10' {
		println('11 then')
	} $else {
		println('11 else')
	}
}
