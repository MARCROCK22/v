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
	extra T
}

struct Top[T] {
	Outer[T]
}

fn main() {
	o := Top[string]{}
	println(o.names(1))
	println(o.names[f64](1.5))
	println(o.name())
}
