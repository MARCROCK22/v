@[generated]
module main

fn main() {
	struct thing {
		n int
	}

	struct Crate[T] {
		v T
	}

	c := Crate[thing]{
		v: thing{5}
	}
	println(c.v.n)
}
