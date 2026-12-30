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

type Boxed[T] = Holder[T]

fn main() {
	b := Boxed[string]{}
	println(b.name() + ' ' + b.names(true))
	i := Boxed[Id]{}
	println(i.name() + ' ' + i.names(true))
}
