module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

type Num = int

$if level == 4 && Num is int {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
