type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn item_of[U](x ?Box[U], other U) U {
	if y := x {
		return y.item
	}
	return other
}

fn main() {
	println(item_of(maybe(Box[Id]{1}), Id(2)))
}
