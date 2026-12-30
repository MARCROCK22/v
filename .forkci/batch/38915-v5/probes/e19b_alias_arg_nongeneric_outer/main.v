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

struct Outer {
	Holder[Id]
}

fn main() {
	o := Outer{}
	println(o.name())
	println(o.names('x'))
	println(o.names[string]('x'))
	println(o.names(Id(1)))
}
