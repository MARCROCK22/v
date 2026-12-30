module shapes

pub struct Shape {
pub:
	n    int
	name string
}

pub struct Holder[T] {
pub:
	value T
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${sizeof(T)},${sizeof(U)}'
}

pub fn run[A](a A) {
	h := Holder[A]{
		value: a
	}
	f := h.names[Shape]
	println(f(Shape{}))
}
