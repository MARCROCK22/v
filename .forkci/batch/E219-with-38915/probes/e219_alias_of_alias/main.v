struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (mut h Holder[T]) set(value T) {
	h.value = value
}

type Boxed[T] = Holder[T]

type Crate[T] = Boxed[T]

struct Outer {
	Crate[string]
}

fn main() {
	mut o := Outer{}
	o.set('ana')
	println(o.get())
	println(o.name())
}
