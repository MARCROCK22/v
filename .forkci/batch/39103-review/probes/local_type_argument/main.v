@[generated]
module main

struct Box[T] {
	v T
}

fn main() {
	struct thing {
		n int
	}

	b := Box[thing]{
		v: thing{5}
	}
	println(b.v.n)
}
