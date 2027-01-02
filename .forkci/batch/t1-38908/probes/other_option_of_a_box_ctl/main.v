type Id = int

struct Box[T] {
	item T
}

fn item_of_option[U](x ?Box[U], d U) U {
	y := x or { return d }
	return y.item
}

fn main() {
	println(item_of_option(?Box[int](Box[int]{1}), 2))
}
