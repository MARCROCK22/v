module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

struct S {
	n int = $if off { 1 } $else { 2 }
}

fn main() {
	println(S{}.n)
}
