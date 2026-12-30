type Id = string

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn item_of[U](x ?Box[U], other U) U {
	y := x or { return other }
	return y.item
}

fn main() {
	println(item_of(maybe(Box[Id]{Id('a')}), Id('b')))
}
