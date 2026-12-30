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

type IntHolder = Holder[int]
type Again = IntHolder

struct Box {
	h  IntHolder
	hs []IntHolder
}

fn param(h &IntHolder) string {
	return h.name() + ' ' + h.names(true)
}

fn main() {
	h := IntHolder{
		value: 1
	}
	println(h.name())
	println(h.names(true))
	println(h.names[bool](true))
	println(param(&h))
	b := Box{
		h: h
		hs: [h]
	}
	println(b.h.name() + ' ' + b.hs[0].names(true))
	a := Again{}
	println(a.name() + ' ' + a.names(true))
}
