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

pub fn result() int {
	mut sum := Box[Thing]{
		v: Thing{1}
	}
	for i in 0 .. 3 {
		sum += Box[Thing]{
			v: Thing{i}
		}
	}
	return sum.v.n
}
