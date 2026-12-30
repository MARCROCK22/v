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

fn main() {
	list := [Boxed[string]{}]
	println(list[0].kind[bool]())
	for b in list {
		println(b.kind[int]())
	}
}
