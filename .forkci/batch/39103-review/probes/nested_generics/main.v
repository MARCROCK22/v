@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

struct Crate[T] {
	items []Box[T]
	last  ?Box[T]
}

fn pack[T](v T) Crate[Box[T]] {
	inner := Box[T]{v}
	return Crate[Box[T]]{
		items: [Box[Box[T]]{inner}]
		last:  Box[Box[T]]{inner}
	}
}

fn first[T](c Crate[T]) T {
	return c.items[0].v
}

fn main() {
	c := pack[thing](thing{5})
	println(first(c).v.n)
	if b := c.last {
		println(b.v.v.n)
	}
	d := pack(Box[thing]{thing{6}})
	println(first(d).v.v.n)
	mut m := map[string]Box[thing]{}
	m['a'] = Box[thing]{thing{7}}
	println(m['a'].v.n)
}
