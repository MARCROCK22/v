type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

type IdBox = Box[Id]

fn item_of[U](x ?Box[U], other U) U {
	y := x or { return other }
	return y.item
}

fn main() {
	println(item_of(maybe(IdBox(Box[Id]{1})), Id(2)))
}
