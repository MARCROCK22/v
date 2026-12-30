@[generated]
module main

fn main() {
	struct Thing {
		n int
	}

	struct Crate[T] {
		v T
	}

	c := Crate[Thing]{
		v: Thing{5}
	}
	println(c.v.n)
}
