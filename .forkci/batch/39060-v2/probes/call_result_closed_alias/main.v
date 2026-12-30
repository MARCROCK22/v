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

type Texts = Boxed[string]

struct Shop {
	texts Texts
}

fn make() Texts {
	return Texts(Holder[string]{})
}

fn main() {
	println(make().kind[bool]())
	s := Shop{
		texts: make()
	}
	println(s.texts.kind[int]())
}
