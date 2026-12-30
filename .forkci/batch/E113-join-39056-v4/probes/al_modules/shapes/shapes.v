module shapes

pub struct Shape {
pub:
	name string
}

pub struct Holder[T] {
pub:
	value T
}

pub type Names = Holder[string]
pub type Shapes = Holder[Shape]

pub fn (h Holder[T]) names[U](_ U) string {
	return '${sizeof(T)},${sizeof(U)}'
}

pub fn run() {
	s := Shapes{
		value: Shape{'q'}
	}
	f := s.names[Shape]
	println(f(Shape{}) == '${sizeof(Shape)},${sizeof(Shape)}')
}
