module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

fn C.a_function_that_does_not_exist() int

fn main() {
	$if off {
		println(C.a_function_that_does_not_exist())
	} $else {
		println('none')
	}
}
