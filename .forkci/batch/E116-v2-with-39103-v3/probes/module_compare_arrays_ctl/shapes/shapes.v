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

fn list(n int) []Box[Thing] {
	return [Box[Thing]{
		v: Thing{n}
	}]
}

pub fn result() string {
	same := list(1) == list(1)
	other := list(1) == list(2)
	found := list(3)[0] in list(3)
	return '${same} ${other} ${found}'
}
