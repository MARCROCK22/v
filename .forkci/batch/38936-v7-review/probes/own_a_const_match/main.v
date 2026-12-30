module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

const n = $match size {
	6 { 8 }
	$else { 4 }
}

fn main() {
	println(n)
}
