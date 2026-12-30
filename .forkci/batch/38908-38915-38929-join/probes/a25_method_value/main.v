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

interface Named {
	name() string
}

fn main() {
	h := IdHolder{}
	f := h.name
	println(f())
	g := h.names[bool]
	println(g(true))
	n := Named(h)
	println(n.name())
	t := spawn h.name()
	println(t.wait())
}
