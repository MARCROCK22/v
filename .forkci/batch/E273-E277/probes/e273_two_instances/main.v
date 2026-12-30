type Id = int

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
	println(item_of(maybe(Box[int]{1}), 2))
	println(item_of(maybe(Box[Id]{3}), Id(4)))
}
