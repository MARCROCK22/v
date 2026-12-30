module main

const low = -5
const level = u8(5)

fn main() {
	$if u8(low) == 251 {
		println('1')
	}
	$if level % 0 == 1 {
		println('2')
	}
	$if level << 40 == 0 {
		println('3')
	}
	$if i64(low) == -5 {
		println('4')
	}
	println('main')
}
