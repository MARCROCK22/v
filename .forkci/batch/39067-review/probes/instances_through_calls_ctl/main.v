struct Box[T] {
	v T
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn (b Box[T]) name() string {
	return T.name
}

fn (b Box[T]) get() T {
	return b.v
}

fn inner[T](x T) string {
	b := Box{
		v: x
	}
	return b.name()
}

fn outer[U](x U) string {
	return inner(x) + ' ' + inner([x]) + ' ' + inner(?U(x))
}

fn main() {
	println(outer(2))
	println(outer('a'))
}
