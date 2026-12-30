struct Box[T] {
	value T
}

fn first(n int, b ...Box[int]) int {
	if b.len == 0 {
		return n
	}
	return b[0].value
}

fn main() {
	println(first(4))
}
