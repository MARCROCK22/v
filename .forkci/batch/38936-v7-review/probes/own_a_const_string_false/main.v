module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

const n = $if size == 6 { 'six' } $else { 'other' }

fn main() {
	println(n)
}
