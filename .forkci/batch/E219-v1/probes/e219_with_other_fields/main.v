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

struct Outer {
	id int = 7
	Boxed[string]
	label string = 'l'
}

fn main() {
	mut o := Outer{}
	o.set('ana')
	println(o.get())
	println(o.name())
	println(o.id)
	println(o.label)
}
