module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

$if off {
	#include "a_header_that_does_not_exist.h"
}

fn main() {
	println('none')
}
