module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'


fn main() {
	n := $if size == 5 { 1 } $else { 0 }
	println(n)
}
