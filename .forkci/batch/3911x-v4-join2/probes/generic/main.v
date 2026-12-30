struct Box[T] {
	name T
}

fn main() {
	println(Box[int]{ name: 3 }.name + 1)
}
