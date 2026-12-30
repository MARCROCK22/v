@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
mut:
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn (mut b Box[T]) set(v T) {
	b.v = v
}

fn (b &Box[T]) with(v T) Box[T] {
	return Box[T]{v}
}

fn main() {
	mut b := Box[thing]{
		v: thing{5}
	}
	println(b.get().n)
	b.set(thing{6})
	println(b.v.n)
	println(b.with(thing{7}).get().n)
	println(Box[thing]{thing{8}}.get().n)
}
