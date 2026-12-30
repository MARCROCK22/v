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

struct Mid[X, Y] {
	Holder[[]Y]
	x X
}

struct Outer[A, B] {
	Mid[B, A]
}

fn show[A, B](o Outer[A, B]) string {
	return o.names(1) + ' ' + o.names[bool](true)
}

fn main() {
	o := Outer[int, string]{}
	println(o.name())
	println(o.names(true))
	println(o.names[bool](true))
	println(show(o))
}
