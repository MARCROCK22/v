module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

$if level == 4 {
	const width = u8(1)
} $else {
	const width = u8(2)
}

$if width == 1 {
	fn init() {
		println('init')
	}
}

fn main() {
	$if width == 2 {
		println('two')
	}
	println(width)
}
