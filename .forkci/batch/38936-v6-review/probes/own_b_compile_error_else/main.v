module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if size < 3 {
		$compile_error('too small')
	} $else {
		println('ok')
	}
}
