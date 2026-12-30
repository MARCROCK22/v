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

type Any = Box[thing] | int

fn text(a Any) string {
	return match a {
		int { 'int ${a}' }
		Box[thing] { 'box ${a.v.n}' }
	}
}

pub fn result() string {
	return text(Any(Box[thing]{
		v: thing{7}
	})) + ', ' + text(Any(8))
}
