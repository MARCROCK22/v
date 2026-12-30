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

type BoxedAgain[T] = Boxed[T]

struct Shop {
	box BoxedAgain[int]
}

fn make() BoxedAgain[string] {
	return BoxedAgain[string]{}
}

fn main() {
	println(make().kind[bool]())
	println(Shop{}.box.kind[bool]())
}
