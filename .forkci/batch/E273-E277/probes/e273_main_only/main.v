type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn main() {
	y := maybe(Box[Id]{1}) or { return }
	println(y.item)
}
