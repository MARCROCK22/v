struct Own[T] {
	q T
}

fn take(b Own[int]) int {
	return b.q
}

fn main() {
	println(second())
	println(take(Own[int]{ q: 1 }))
}
