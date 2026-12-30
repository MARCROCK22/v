struct Box[T] {
	value T
}

fn first(b ...int) int {
	if b.len == 0 {
		return 0
	}
	return b[0]
}

fn main() {
	println(first())
}
