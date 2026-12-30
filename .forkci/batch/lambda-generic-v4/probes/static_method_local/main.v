struct Box[T] {
	items []T
}

fn same[U](x U) U {
	return x
}

fn Box.of[T](x T) Box[T] {
	w := [x, x]
	y := same(w)
	return Box[T]{
		items: y
	}
}

fn main() {
	println(Box.of('s').items)
}
