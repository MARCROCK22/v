struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn (b Box[T]) same[U](x U) U {
	return x
}

fn main() {
	b := Box[[]string]{['a', 'b']}
	println(b.get()[0..1].join('-'))
	println(b.same(['a', 'c'])[0..2].join('-'))
}
