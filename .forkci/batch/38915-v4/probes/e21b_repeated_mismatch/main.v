struct Holder[T] {
	value T
}

fn (h Holder[T]) own[T]() T {
	return h.value
}

struct Outer[A, B] {
	Holder[B]
	a A
}

fn main() {
	o := Outer[string, int]{}
	println(o.own[string]())
}
