module shapes

pub struct Shape {
pub:
	name string
	size int
}

pub struct Holder[T] {
pub:
	value T
}

pub fn (h Holder[T]) names[U](_ U) string {
	return '${sizeof(T)},${sizeof(U)}'
}

pub fn run() {
	h := Holder[Shape]{
		value: Shape{'q', 1}
	}
	$for field in Shape.fields {
		f := h.names[Shape]
		println(field.name + ' ' + (f(Shape{}) == '${sizeof(Shape)},${sizeof(Shape)}').str())
	}
}
