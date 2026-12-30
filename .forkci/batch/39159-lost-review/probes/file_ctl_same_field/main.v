struct Box[T] {
	v T
}

fn take(b Box[int]) int {
	return b.v
}

fn main() {
	println(second())
	println(take(Box[int]{ v: 1 }))
}
