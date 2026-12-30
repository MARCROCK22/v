module main

type Num = int

const size = 5
const flags = 5
const doubled = size * 2
const level = u8(5)
const ratio = 1.5
const minus = -5
const hex = 0x10
const big = 1_000_000
const on = true

$if level == 5 {
	fn a() int {
		return 1
	}
} $else {
	fn a() int {
		return 2
	}
}

fn main() {
	println(a())
}
