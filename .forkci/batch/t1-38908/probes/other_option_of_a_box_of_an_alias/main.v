type Id = int

struct Box[T] {
	item T
}

fn item_of_option[U](x ?Box[U], d U) U {
	y := x or { return d }
	return y.item
}

fn main() {
	println(item_of_option(?Box[Id](Box[Id]{Id(1)}), Id(2)))
}
