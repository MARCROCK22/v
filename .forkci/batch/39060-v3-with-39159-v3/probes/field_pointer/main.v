struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

struct Shop {
	box &Boxed[string]
}

fn main() {
	s := Shop{
		box: &Boxed[string]{}
	}
	println(s.box.kind[bool]())
}
