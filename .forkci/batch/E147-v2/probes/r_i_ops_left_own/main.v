module main

type Num = int

const size = 5
const flags = 5
const doubled = size * 2
const level = u8(5)
const ratio = 1.5
const minus = -5
const hex = 0x10
const big = 1_000_000
const on = true
const name = 'x'

fn make() int {
	return 5
}

const made = make()

fn main() {
	$if size % 0 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if level < 4 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if size << 30 == 0 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if size << 40 == 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if big * big == 0 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if minus ** 2 == 25 {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if size ** -1 == 0 {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if minus << 1 == -10 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if minus >>> 1 == 0 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if ratio / 0 > 1.0 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if doubled & 2 == 2 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if level & 4 == 4 {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if made + 1 == 6 {
		println('12 then')
	} $else {
		println('12 else')
	}
}
