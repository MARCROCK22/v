struct Box[T] {
	v T
}

fn main() {
	println(Box[int]{5}.v)
}
