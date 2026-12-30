module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

const n = $if off { 8 } $else { 4 }

fn main() {
	println(n)
}
