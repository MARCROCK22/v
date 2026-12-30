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
	println(wrap[[]string](names).value[7] or { 'none' })
}
