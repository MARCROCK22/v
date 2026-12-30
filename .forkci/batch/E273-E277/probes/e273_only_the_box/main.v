type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn name_of[U](x ?Box[U]) string {
	y := x or { return 'none' }
	_ = y
	return U.name
}

fn main() {
	println(name_of(maybe(Box[Id]{1})))
}
