module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

const list = [$if off { 1 } $else { 2 }, 3]!

fn main() {
	println(list)
}
