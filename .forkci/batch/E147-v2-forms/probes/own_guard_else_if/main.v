module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

$if level == 4 {
	fn name() string {
		return 'four'
	}
} $else $if doubled == 10 {
	fn name() string {
		return 'ten'
	}
} $else {
	fn name() string {
		return 'else'
	}
}

fn main() {
	println(name())
}
