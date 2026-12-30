struct Box[T] {
	value T
}

fn wrap[T](x T) Box[T] {
	return Box[T]{
		value: x
	}
}

fn main() {
	names := ['a', 'b', 'c']
	b := wrap(names)
	println(b.value[7] or { 'none' })
}
