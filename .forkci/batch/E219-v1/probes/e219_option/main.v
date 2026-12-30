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
	Boxed[string]
}

fn make(ok bool) ?Outer {
	if ok {
		return Outer{}
	}
	return none
}

fn show() ?string {
	return make(true)?.name()
}

fn main() {
	println(show() or { 'none' })
	if o := make(true) {
		println(o.name())
	}
}
