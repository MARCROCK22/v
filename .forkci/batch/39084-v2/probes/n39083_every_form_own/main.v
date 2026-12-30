const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const size = 5
const sum = 2 + 3
const low = -0x5
const text = '0x10'

fn main() {
	$if mask == 16 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if 16 == mask {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if mask == 0b1_0000 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if mask == 0o20 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if mask != 16 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if mask != 17 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if mask == 10 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if limit == 1000000 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if limit == 0xf4240 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if size == 0b101 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if size == 0o5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if (size) == 5 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if (size) == (0x5) {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if size == -0x5 {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if ratio == 1.50 {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if ratio != 1.50 {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if ratio >= 1.5 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if 2 > ratio {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if sum == 5 {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if sum == 0x5 {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if low == -5 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if low == -0b101 {
		println('21 then')
	} $else {
		println('21 else')
	}
	$if mask + 1 == 0x11 {
		println('22 then')
	} $else {
		println('22 else')
	}
	$if mask == 16 && size == 0x5 {
		println('23 then')
	} $else {
		println('23 else')
	}
	$if mask == 17 || size == 0x6 {
		println('24 then')
	} $else {
		println('24 else')
	}
	$if !(mask == 16) {
		println('25 then')
	} $else {
		println('25 else')
	}
	$if text == '16' {
		println('26 then')
	} $else {
		println('26 else')
	}
	$if text == '0x10' {
		println('27 then')
	} $else {
		println('27 else')
	}
}
