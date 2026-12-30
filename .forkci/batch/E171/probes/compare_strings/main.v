const size = 2

struct Box[T] {
	value T
}

fn boxes(n int) [size]Box[string] {
	return [Box[string]{'a${n}'}, Box[string]{'b${n}'}]!
}

fn main() {
	println(boxes(1) == boxes(1))
	println(boxes(1) == boxes(2))
	println(boxes(1) != boxes(2))
}
