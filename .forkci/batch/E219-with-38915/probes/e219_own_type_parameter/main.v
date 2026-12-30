struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (mut h Holder[T]) set(value T) {
	h.value = value
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

struct Outer {
	Boxed[string]
}

fn main() {
	o := Outer{}
	println(o.names[bool](true))
	println(o.names(1.5))
}
