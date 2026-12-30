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

type Any = Box[Thing] | int

fn text(a Any) string {
	return match a {
		int { 'int ${a}' }
		Box[Thing] { 'box ${a.v.n}' }
	}
}

pub fn result() string {
	return text(Any(Box[Thing]{
		v: Thing{7}
	})) + ', ' + text(Any(8))
}
