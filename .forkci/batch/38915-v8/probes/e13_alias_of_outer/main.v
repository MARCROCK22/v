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

type StringOuter = Outer[string]
type Again = StringOuter

fn main() {
	o := StringOuter{}
	println(o.names(1))
	println(o.names[int](1))
	println(o.name())
	a := Again{}
	println(a.names(1))
	println(a.names[int](1))
}
