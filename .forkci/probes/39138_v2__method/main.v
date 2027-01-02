fn wrap[T](x T) []T {
	return [x]
}

fn same[T](x T) T {
	return x
}

struct Box[T] {
	value T
}

fn box[T](x T) Box[T] {
	return Box[T]{
		value: x
	}
}

fn (b Box[T]) get() T {
	return b.value
}

fn (b Box[T]) with[U](y U) Box[U] {
	return Box[U]{
		value: y
	}
}

fn show[T](x T) {
	println(box(x).get().str())
	println(wrap(box(x).get()).str())
	println(box(x).value.str())
}

fn main() {
	show(1)
	show('a')
}
