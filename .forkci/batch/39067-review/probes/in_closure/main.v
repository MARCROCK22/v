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
	f := fn [x] () string {
		return Box{
			v: x
		}.name()
	}
	return f()
}

fn main() {
	println(make(2))
	println(make('a'))
}
