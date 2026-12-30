struct Box[T] {
	v T
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn make[T](x T) Box[T] {
	return Box[T]{
		v: x
	}.with(x)
}

fn main() {
	println(make(2).v)
}
