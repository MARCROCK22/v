fn same[T](x T) T {
	return x
}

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
	println(wrap(names).value[7] or { 'none' })
}
