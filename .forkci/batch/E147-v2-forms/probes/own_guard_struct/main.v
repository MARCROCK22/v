module main

const size = 5
const doubled = size * 2
const level = u8(5)
const on = true

$if doubled == 11 {
	struct Shape {
		wrong int = 1
	}
} $else {
	struct Shape {
		size int = 2
	}
}

fn main() {
	println(Shape{}.size)
}
