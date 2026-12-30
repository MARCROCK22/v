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
	x := ?Box[Id](Box[Id]{1})
	println(item_of(x, Id(2)))
}
