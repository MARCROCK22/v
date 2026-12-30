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
	Holder[string]
}

struct Top {
	Outer
}

struct TopG[T] {
	Outer
	extra T
}

fn main() {
	o := Outer{}
	println(o.names(1))
	println(o.names[int](1))
	println(o.name())
	t := Top{}
	println(t.names(1))
	println(t.names[int](1))
	g := TopG[int]{}
	println(g.names(1))
	println(g.names[int](1))
	println(g.name())
}
