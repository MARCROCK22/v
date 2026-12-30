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

struct Outer {
	&Holder[string]
}

fn main() {
	o := Outer{
		Holder: &Holder[string]{
			value: 'ana'
		}
	}
	println(o.get())
}
