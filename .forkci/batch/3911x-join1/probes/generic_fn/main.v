struct Box[T] {
	name T
}

fn add[T](a T, b T) T {
	return Box[T]{ name: a }.name + b
}

fn main() {
	println(add(3, 1))
	println(add('a', 'b'))
}
