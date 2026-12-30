type Id = int
type Id2 = Id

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
type Again = IdHolder
type Id2Holder = Holder[Id2]

fn main() {
	a := Again{
		value: 1
	}
	println(a.name())
	println(a.get())
	println(a.names(true))
	println(a.names[bool](true))
	b := Id2Holder{
		value: 2
	}
	println(b.name())
	println(b.names(true))
	println(b.names[bool](true))
	c := Again(IdHolder(Holder[Id]{ value: 3 }))
	println(c.name())
}
