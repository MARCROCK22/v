import other

struct Box[T] {
	q T
}

fn take(b Box[int]) int {
	return b.q
}

fn main() {
	println(other.table())
	println(take(Box[int]{ q: 1 }))
}
