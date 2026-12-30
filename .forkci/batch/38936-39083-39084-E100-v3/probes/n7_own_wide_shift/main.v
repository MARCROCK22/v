module main

const wide = 5000000000

fn main() {
	$if wide >> 32 == 1 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if wide >> 40 == 0 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if wide << 1 == 10000000000 {
		println('2 then')
	} $else {
		println('2 else')
	}
}
