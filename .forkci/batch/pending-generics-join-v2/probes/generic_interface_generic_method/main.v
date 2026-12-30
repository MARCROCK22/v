interface Shelf[T] {
	get() T
}

struct Box[T] {
	item T
}

fn (b Box[T]) get() T {
	return b.item
}

fn (s Shelf[T]) tag[U](u U) string {
	return '${s.get()}:${u}'
}

fn main() {
	s := Shelf[int](Box[int]{
		item: 4
	})
	f := s.tag[string]
	println(f('x'))
	g := s.get
	println(g())
}
