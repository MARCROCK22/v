module shapes

pub struct Shape {
pub:
	name string
}

pub struct Holder[T] {
pub:
	value T
}

pub fn new[T](x T) Holder[T] {
	return Holder[T]{
		value: x
	}
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${sizeof(T)},${sizeof(U)}'
}

pub fn run[A](a A) {
	h := Holder[A]{
		value: a
	}
	f := h.names[A]
	println(f(a) == '${sizeof(A)},${sizeof(A)}')
	g := h.names[Shape]
	println(g(Shape{}) == '${sizeof(A)},${sizeof(Shape)}')
}
