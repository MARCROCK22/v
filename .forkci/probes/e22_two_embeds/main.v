struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

struct List[T] {
	items []T
}

fn (l List[T]) kinds[U](_ U) string {
	return 'list ${T.name},${U.name}'
}

struct Outer[A, B] {
	Holder[B]
	List[[]A]
}

fn main() {
	o := Outer[int, string]{}
	println(o.names(true))
	println(o.kinds(true))
	println(o.names[int](1))
	println(o.kinds[int](1))
}
