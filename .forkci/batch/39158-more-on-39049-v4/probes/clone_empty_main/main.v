import maker

struct Box[T] {
	q T
}

fn main() {
	println(maker.pick[int](5))
	println(Box[int]{ q: 1 }.q)
}
