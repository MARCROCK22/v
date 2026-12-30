module unknowns

pub struct Item {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn (b Box[T]) get() T {
	return b.v
}

pub interface Named {
	name(i Item) string
}

pub enum Kind {
	one
	two
}

pub type Num = int

pub type Either = Item | string

pub fn make(n int) Item {
	return Item{n}
}

pub fn maybe(n int) ?Item {
	return if n > 0 { Item{n} } else { none }
}

pub fn must(n int) !Item {
	return if n > 0 { Item{n} } else { error('neg') }
}

pub fn wrap[T](v T) Box[T] {
	return Box[T]{v}
}

pub fn (i Item) twice() Item {
	return Item{i.n * 2}
}

pub fn (i Item) + (j Item) Item {
	return Item{i.n + j.n}
}
