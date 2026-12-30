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

fn make[T](x T) {
	inner := Box{
		v: x
	}
	outer := Box{
		v: inner.with(x)
	}
	println(outer.get().name())
}

fn main() {
	make(2)
	make('a')
}
