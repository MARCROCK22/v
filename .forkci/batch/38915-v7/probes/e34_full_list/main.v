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

struct Outer[T] {
	Holder[T]
}

fn main() {
	h := Holder[string]{}
	println(h.names[string, int](1))
	o := Outer[string]{}
	println(o.names[string, int](1))
}
