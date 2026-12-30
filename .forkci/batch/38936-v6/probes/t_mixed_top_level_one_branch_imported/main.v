module main

import shape

$if shape.Num is int && shape.five == 5 {
	fn init() {
		println('init')
	}
}

fn main() {
	println('main')
}
