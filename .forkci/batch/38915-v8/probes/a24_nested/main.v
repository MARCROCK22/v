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
type Deep = Holder[IdHolder]
type Deep2 = Holder[Holder[Id]]

fn main() {
	d := Deep{}
	println(d.name())
	println(d.get().name())
	println(d.names(true))
	e := Deep2{}
	println(e.name())
	println(e.get().name())
	println(e.names(true))
}
