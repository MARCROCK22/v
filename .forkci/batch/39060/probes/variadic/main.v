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

fn (h Holder[T]) all[U](list ...U) string {
	return '${T.name},${U.name},${list.len}'
}

type Boxed[T] = Holder[T]

fn main() {
	b := Boxed[string]{}
	println(b.all[int](1, 2))
}
