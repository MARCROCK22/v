module main

import a

$if a.width == 21 {
	fn init() {
		println('init')
	}
}

$if a.width == 22 {
	fn name() string {
		return 'ok'
	}
}

fn main() {
	println(name())
}
