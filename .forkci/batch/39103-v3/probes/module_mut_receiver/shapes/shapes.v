@[generated]
module shapes

struct thing {
	n int
}

fn (a thing) + (b thing) thing {
	return thing{a.n + b.n}
}

struct Box[T] {
mut:
	v T
}

fn (a Box[T]) + (b Box[T]) Box[T] {
	return Box[T]{
		v: a.v + b.v
	}
}

fn (mut b Box[T]) set(v T) {
	b.v = v
}

fn change(mut b Box[thing]) {
	b.set(thing{9})
}

pub fn result() int {
	mut b := Box[thing]{}
	change(mut b)
	p := &b
	return p.v.n
}
