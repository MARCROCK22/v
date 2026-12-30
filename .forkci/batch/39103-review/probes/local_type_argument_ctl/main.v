@[generated]
module main

struct Box[T] {
	v T
}

fn main() {
	struct Thing {
		n int
	}

	b := Box[Thing]{
		v: Thing{5}
	}
	println(b.v.n)
}
