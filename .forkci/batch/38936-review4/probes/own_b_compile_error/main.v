module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if size != 5 {
		$compile_error('not five')
	}
	println('ok')
}
