type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn item_of[U](x ?Box[U], other Box[U]) U {
	return (x or { other }).item
}

fn main() {
	println(item_of(maybe(Box[Id]{1}), Box[Id]{2}))
}
