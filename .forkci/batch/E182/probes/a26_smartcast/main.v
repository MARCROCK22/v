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

struct Other {}

type Any = IdHolder | Other

fn main() {
	a := Any(IdHolder{})
	if a is IdHolder {
		println(a.name())
		println(a.names(true))
	}
	match a {
		IdHolder { println(a.names[bool](true)) }
		Other {}
	}
}
