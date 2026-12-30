module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn main() {
	b := Box[thing]{
		v: thing{5}
	}
	println(b.v.n)
	println(b.get().n)
	boxes := [Box[thing]{
		v: thing{6}
	}]
	println(boxes[0].v.n)
}
