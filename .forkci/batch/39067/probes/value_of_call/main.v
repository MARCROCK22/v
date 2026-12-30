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

fn (b Box[T]) kind[U](u U) string {
	return '${T.name},${U.name},${u}'
}

fn same[E](x E) E {
	return x
}

fn make[T](x T) string {
	return Box{
		v: same(x)
	}.name()
}

fn main() {
	println(make(2))
	println(make('a'))
}
