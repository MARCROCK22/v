struct Box[T] {
	value T
}

fn first(b ...Box[int]) int {
	if b.len == 0 {
		return 0
	}
	return b[0].value
}

fn main() {
	println(first(Box[int]{3}, Box[int]{4}))
}
