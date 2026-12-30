module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if off {
		x := 1
	} $else {
		println('else')
	}
}
