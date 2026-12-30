const size = 2

struct Box[T] {
	value T
}

fn fill[T](v T) [size]Box[T] {
	return [size]Box[T]{init: Box[T]{v}}
}

fn main() {
	println(fill(4)[1].value)
	println(fill('s')[1].value)
}
