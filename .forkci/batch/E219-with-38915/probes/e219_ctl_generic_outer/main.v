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

struct Outer[T] {
	Holder[T]
}

fn main() {
	mut a := Outer[string]{}
	a.set('ana')
	println(a.get())
	println(a.name())
	mut b := Outer[int]{}
	b.set(4)
	println(b.get())
	println(b.name())
}
