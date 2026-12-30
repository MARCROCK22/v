struct Box[T] {
	item T
}

fn (b Box[T]) own[T]() T {
	return b.item
}

fn (b Box[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (b Box[T]) both2[U, T](_ U) string {
	return '${T.name},${U.name}'
}

fn main() {
	b := Box[string]{'q'}
	f := b.own[string]
	println(f())
	g := b.both[string, int]
	println(g(1))
	h := b.both2[int, string]
	println(h(1))
}
