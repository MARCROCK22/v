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

type IdHolder = Holder[Id]

struct Outer {
	IdHolder
}

struct OuterG[T] {
	IdHolder
	extra T
}

fn main() {
	o := Outer{}
	println(o.name())
	println(o.names(true))
	println(o.names[bool](true))
	g := OuterG[string]{}
	println(g.name())
	println(g.names(true))
	println(g.names[bool](true))
}
