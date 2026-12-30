module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

const n = $if off { 1 } $else { 2 }

$if n == 2 {
	const m = 20
} $else {
	const m = 10
}

fn main() {
	println(m)
}
