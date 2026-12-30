@[generated]
module main

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn main() {
	struct Thing {
		n int
	}

	b := Box[Thing]{
		v: Thing{5}
	}
	println(b.get().n)
	list := [b, Box[Thing]{
		v: Thing{6}
	}]
	println(list[1].v.n)
	mut by_name := map[string]Box[Thing]{}
	by_name['a'] = b
	println(by_name['a'].v.n)
	fixed := [2]Box[Thing]{}
	println(fixed.len)
	println(fixed[1].v.n)
	println(b == list[0])
	println(b == list[1])
}
