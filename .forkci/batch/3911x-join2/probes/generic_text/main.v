struct Box[T] {
	name T
}

fn main() {
	println(Box[string]{ name: 'a' }.name + 'b')
}
