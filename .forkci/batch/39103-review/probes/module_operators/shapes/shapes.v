@[generated]
module shapes

struct thing {
	n int
}

fn (a thing) + (b thing) thing {
	return thing{a.n + b.n}
}

struct Box[T] {
	v T
}

fn (a Box[T]) + (b Box[T]) Box[T] {
	return Box[T]{a.v + b.v}
}

fn (a Box[T]) == (b Box[T]) bool {
	return a.v == b.v
}

struct Crate[T] {
	v T
}

pub fn total() int {
	a := Box[thing]{thing{2}}
	b := Box[thing]{thing{3}}
	c := a + b
	return c.v.n
}

pub fn same(x int, y int) bool {
	a := Box[thing]{thing{x}}
	b := Box[thing]{thing{y}}
	return a == b
}

pub fn same_plain(x int, y int) bool {
	a := Crate[thing]{thing{x}}
	b := Crate[thing]{thing{y}}
	return a == b
}
