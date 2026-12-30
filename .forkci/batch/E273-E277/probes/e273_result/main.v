type Id = int

struct Box[T] {
	item T
}

fn maybe[T](x T) ?T {
	return x
}

fn made[U](x U) !Box[U] {
	return Box[U]{x}
}

fn item_of[U](x U) U {
	y := made(x) or { return x }
	return y.item
}

fn main() {
	println(item_of(Id(1)))
}
