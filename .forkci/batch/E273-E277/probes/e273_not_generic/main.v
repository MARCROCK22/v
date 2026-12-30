type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn item_of(x ?Box[Id]) int {
	y := x or { return 2 }
	return int(y.item)
}

fn main() {
	println(item_of(maybe(Box[Id]{1})))
}
