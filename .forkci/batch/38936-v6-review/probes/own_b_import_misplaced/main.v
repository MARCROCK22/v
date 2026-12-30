module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

fn f() int {
	return 1
}

$if off {
	import os
}

fn main() {
	println(f())
}
