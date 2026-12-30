@[generated]
module main

struct Box[T] {
	v T
}

fn one() int {
	struct thing {
		n int
	}

	b := Box[thing]{
		v: thing{1}
	}
	return b.v.n
}

fn two() string {
	struct thing {
		a int
		s string
	}

	b := Box[thing]{
		v: thing{2, 'two'}
	}
	return b.v.s
}

fn main() {
	println(one())
	println(two())
}
