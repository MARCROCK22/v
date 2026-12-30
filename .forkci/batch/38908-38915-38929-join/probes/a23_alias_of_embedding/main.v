type Id = int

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

type IdOuter = Outer[Id]

fn main() {
	o := IdOuter{}
	println(o.name())
	println(o.names(true))
	println(o.names[bool](true))
}
