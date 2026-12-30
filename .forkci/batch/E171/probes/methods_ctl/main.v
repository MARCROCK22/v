const size = 2

struct Box[T] {
	value T
}

fn (b Box[T]) get() T {
	return b.value
}

fn main() {
	a := [2]Box[int]{init: Box[int]{index}}
	println(a[1].get())
}
