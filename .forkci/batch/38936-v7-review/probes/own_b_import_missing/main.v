module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

$if off {
	import a_module_that_does_not_exist
}

fn main() {
	println('none')
}
