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

fn (b Box[T]) maybe(ok bool) ?T {
	if ok {
		return b.v
	}
	return none
}

fn make[T](x T, y T) T {
	return Box{
		v: x
	}.maybe(false) or { y }
}

fn main() {
	println(make(2, 3))
}
