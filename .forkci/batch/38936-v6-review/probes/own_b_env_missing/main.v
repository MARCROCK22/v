module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if off {
		println($env('A_VARIABLE_THAT_IS_NOT_SET'))
	} $else {
		println('none')
	}
}
