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

fn (b Box[T]) text() string {
	return wrap(b.value).str() + same(b.value).str()
}

fn (b Box[T]) text_of(y T) string {
	return wrap(y).str() + wrap(b).len.str()
}

fn main() {
	println(box(1).text())
	println(box(true).text())
	println(box(1).text_of(2))
	b := box(true)
	println(b.text_of(false))
}
