module main

const low = -5
const ratio = -1.5
const size = 5
const on = true

const rest = $if low % 0 == 1 { 1 } $else { 2 }

fn main() {
	println(rest)
}
