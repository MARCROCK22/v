struct Box[T] {
	name T
}

fn main() {
	println(Box{ name: 3 }.name + 1)
}
