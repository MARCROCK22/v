struct Box[T] {
	q T
}

fn main() {
	println(Box[int]{ q: 1 }.q)
	println(second())
}
