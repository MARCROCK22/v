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

pub fn result() int {
	mut sum := Box[thing]{
		v: thing{1}
	}
	for i in 0 .. 3 {
		sum += Box[thing]{
			v: thing{i}
		}
	}
	return sum.v.n
}
