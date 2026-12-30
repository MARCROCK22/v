module main

struct Box[T] {
	v T
}

fn (b Box[T]) with[U](v U) Box[U] {
	return Box[U]{v}
}

fn wrap[T](x T) Box[T] {
	return Box[T]{x}
}

fn unwrap[T](b Box[T]) T {
	return b.v
}

fn chain[T](x T) T {
	return unwrap(wrap(unwrap(wrap(x))))
}

struct Generic {
	n int
}

fn main() {
	println(chain(1))
	println(chain('a'))
	println(chain(Generic{3}).n)
	println(unwrap(wrap([1, 2])).len)
	println(wrap(1).with('b').v)
}
