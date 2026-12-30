interface Shelf[T] {
	get() T
}

struct Numbers {
	n int
}

fn (s Numbers) get() int {
	return s.n
}

fn get[T](shelf Shelf[T]) T {
	return shelf.get()
}

fn main() {
	println(get[int](Numbers{4}))
}
