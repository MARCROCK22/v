import other

struct Box[T] {
	a T
}

fn take(b Box[int]) int {
	return b.a
}

fn main() {
	println(other.list())
	println(take(Box[int]{ a: 1 }))
}
