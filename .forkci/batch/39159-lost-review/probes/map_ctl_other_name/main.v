import other

struct Own[T] {
	q T
}

fn take(b Own[int]) int {
	return b.q
}

fn main() {
	println(other.table())
	println(take(Own[int]{ q: 1 }))
}
