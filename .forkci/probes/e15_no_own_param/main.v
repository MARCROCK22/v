struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h &Holder[T]) get() T {
	return h.value
}

fn (mut h Holder[T]) set(v T) {
	h.value = v
}

struct Rev[A, B] {
	Holder[B]
	a A
}

struct Deep[X, Y] {
	Rev[Y, []X]
}

fn main() {
	mut r := Rev[int, string]{}
	r.set('s')
	println('${r.name()} ${r.get()}')
	mut d := Deep[int, string]{}
	d.set([1, 2])
	println('${d.name()} ${d.get()}')
}
