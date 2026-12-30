@[generated]
module shapes

struct Thing {
	n int
}

fn (a Thing) + (b Thing) Thing {
	return Thing{a.n + b.n}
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
	a := Box[Thing]{Thing{2}}
	b := Box[Thing]{Thing{3}}
	c := a + b
	return c.v.n
}

pub fn same(x int, y int) bool {
	a := Box[Thing]{Thing{x}}
	b := Box[Thing]{Thing{y}}
	return a == b
}

pub fn same_plain(x int, y int) bool {
	a := Crate[Thing]{Thing{x}}
	b := Crate[Thing]{Thing{y}}
	return a == b
}
