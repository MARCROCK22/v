module main

type Num = int

const size = 5

$if Num is int && size == 5 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
