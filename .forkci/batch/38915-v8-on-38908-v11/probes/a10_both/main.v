type Id = int
type Key = int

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
type KeyHolder = Holder[Key]
type IntHolder = Holder[int]

fn main() {
	i := IntHolder{ value: 1 }
	h := IdHolder{ value: 2 }
	k := KeyHolder{ value: 3 }
	d := Holder[int]{ value: 4 }
	e := Holder[Id]{ value: 5 }
	println('${i.name()} ${h.name()} ${k.name()} ${d.name()} ${e.name()}')
	println('${i.get()} ${h.get()} ${k.get()} ${d.get()} ${e.get()}')
	println('${i.names(true)} ${h.names(true)} ${k.names(true)} ${d.names(true)} ${e.names(true)}')
	println('${i.names[bool](true)} ${h.names[bool](true)} ${k.names[bool](true)}')
}
