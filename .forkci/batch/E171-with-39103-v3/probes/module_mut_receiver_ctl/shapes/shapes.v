@[generated]
module shapes

struct Thing {
	n int
}

fn (a Thing) + (b Thing) Thing {
	return Thing{a.n + b.n}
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

fn change(mut b Box[Thing]) {
	b.set(Thing{9})
}

pub fn result() int {
	mut b := Box[Thing]{}
	change(mut b)
	p := &b
	return p.v.n
}
