module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

const a = $if low ** 2 == 25 { 1 } $else { 2 }
const b = $if low == 5 { 1 } $else { 2 }

fn main() {
	println(a)
	println(b)
}
