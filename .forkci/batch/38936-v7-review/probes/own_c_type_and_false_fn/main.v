module main

type Num = int

const size = 5
const on = true
const off = false
const name = 'x'

$if Num is int && size == 6 {
	fn a() string {
		return 'then'
	}
} $else {
	fn a() string {
		return 'else'
	}
}

fn main() {
	println(a())
}
