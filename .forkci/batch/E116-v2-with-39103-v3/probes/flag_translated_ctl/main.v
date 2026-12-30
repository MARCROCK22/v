module main

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn (b Box[T]) get() T {
	return b.v
}

fn main() {
	b := Box[Thing]{
		v: Thing{5}
	}
	println(b.v.n)
	println(b.get().n)
	boxes := [Box[Thing]{
		v: Thing{6}
	}]
	println(boxes[0].v.n)
}
