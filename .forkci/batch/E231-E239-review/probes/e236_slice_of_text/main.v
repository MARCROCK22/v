struct Box[T] {
	value T
}

fn wrap[T](x T) Box[T] {
	return Box[T]{
		value: x
	}
}

fn main() {
	println('${wrap([1, 2]).value[..1]}')
}
