import shape

fn main() {
	$if shape.mask == 16 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if 16 == shape.mask {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if shape.mask == 0b1_0000 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if shape.mask == 0o20 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if shape.mask != 16 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if shape.mask != 17 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if shape.mask == 10 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if shape.limit == 1000000 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if shape.limit == 0xf4240 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if shape.size == 0b101 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if shape.size == 0o5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if (shape.size) == 5 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if (shape.size) == (0x5) {
		println('12 then')
	} $else {
		println('12 else')
	}
	$if shape.size == -0x5 {
		println('13 then')
	} $else {
		println('13 else')
	}
	$if shape.ratio == 1.50 {
		println('14 then')
	} $else {
		println('14 else')
	}
	$if shape.ratio != 1.50 {
		println('15 then')
	} $else {
		println('15 else')
	}
	$if shape.ratio >= 1.5 {
		println('16 then')
	} $else {
		println('16 else')
	}
	$if 2 > shape.ratio {
		println('17 then')
	} $else {
		println('17 else')
	}
	$if shape.sum == 5 {
		println('18 then')
	} $else {
		println('18 else')
	}
	$if shape.sum == 0x5 {
		println('19 then')
	} $else {
		println('19 else')
	}
	$if shape.low == -5 {
		println('20 then')
	} $else {
		println('20 else')
	}
	$if shape.low == -0b101 {
		println('21 then')
	} $else {
		println('21 else')
	}
	$if shape.mask + 1 == 0x11 {
		println('22 then')
	} $else {
		println('22 else')
	}
	$if shape.mask == 16 && shape.size == 0x5 {
		println('23 then')
	} $else {
		println('23 else')
	}
	$if shape.mask == 17 || shape.size == 0x6 {
		println('24 then')
	} $else {
		println('24 else')
	}
	$if !(shape.mask == 16) {
		println('25 then')
	} $else {
		println('25 else')
	}
	$if shape.text == '16' {
		println('26 then')
	} $else {
		println('26 else')
	}
	$if shape.text == '0x10' {
		println('27 then')
	} $else {
		println('27 else')
	}
}
