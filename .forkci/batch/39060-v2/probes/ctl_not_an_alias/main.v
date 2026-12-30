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
	box Holder[string]
}

fn make_plain() Holder[string] {
	return Holder[string]{}
}

fn main() {
	println(make_plain().kind[bool]())
	println(Shop{}.box.kind[int]())
	println(Holder[f64]{}.kind[int]())
}
