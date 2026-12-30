module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

$if on {
	#flag -DFOO=3
} $else {
	#flag -DFOO=4
}

fn main() {
	println(int(C.FOO))
}
