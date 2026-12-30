module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

$if size == 6 && Num is int {
	const a = 1
} $else {
	const a = 0
}

fn main() {
	println(a)
}
