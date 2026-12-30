module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

$if level == 5 {
	$compile_error('five')
}

fn main() {
	println('main')
}
