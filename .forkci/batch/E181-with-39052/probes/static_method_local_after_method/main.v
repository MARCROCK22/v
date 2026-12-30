struct Box[T] {
	items []T
}

fn same[U](x U) U {
	return x
}

fn (b Box[T]) more[U](u U) string {
	w := b.items
	z := same(w)
	return '${z.len} ${u}'
}

fn Box.of[T](x T) Box[T] {
	w := [x, x]
	y := same(w)
	return Box[T]{
		items: y
	}
}

fn main() {
	println(Box.of('s').more(1))
}
