struct Vec {
	y int
}

struct Box[T] {
	v T
}

fn make[T](x T) Box[T] {
	return Box[T]{x}
}

fn show[T](x T) {
	println(make(5).v)
	println(make(x).v)
}

fn main() {
	show(7)
}
