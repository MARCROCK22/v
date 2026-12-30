module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

fn twice(n int) int {
	return n * 2
}

const n = twice($if off { 1 } $else { 2 })

fn main() {
	println(n)
}
