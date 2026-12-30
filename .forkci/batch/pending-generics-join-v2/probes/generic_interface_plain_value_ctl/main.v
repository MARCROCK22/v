interface Shelf[T] {
	get() T
}

struct Box[T] {
	item T
}

fn (b Box[T]) get() T {
	return b.item
}

fn main() {
	s := Shelf[int](Box[int]{
		item: 4
	})
	f := s.get
	println(f())
}
