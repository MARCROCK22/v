module main
import os

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	$if off {
		println(os.args)
	} $else {
		println('none')
	}
}
