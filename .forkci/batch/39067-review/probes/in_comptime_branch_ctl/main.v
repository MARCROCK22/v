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

fn make[T](x T) string {
	$if T is int {
		b := Box{
			v: x
		}
		return b.name()
	} $else {
		return 'other'
	}
}

fn main() {
	println(make(2))
	println(make('a'))
}
