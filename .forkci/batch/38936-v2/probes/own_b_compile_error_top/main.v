module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

$if size != 5 {
	$compile_error('not five')
}

fn main() {
	println('ok')
}
