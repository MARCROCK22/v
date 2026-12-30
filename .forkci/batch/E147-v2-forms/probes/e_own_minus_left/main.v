module main

const low = -5

fn main() {
	$if low >>> 1 == 0 {
		println('1')
	}
	$if low % 0 == 1 {
		println('2')
	}
	$if low * 2000000000 == 0 {
		println('3')
	}
	println('main')
}
