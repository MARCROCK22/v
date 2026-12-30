@[generated]
module main

struct Box[T] {
	v T
}

fn one() int {
	struct Thing {
		n int
	}

	b := Box[Thing]{
		v: Thing{1}
	}
	return b.v.n
}

fn two() string {
	struct Thing {
		a int
		s string
	}

	b := Box[Thing]{
		v: Thing{2, 'two'}
	}
	return b.v.s
}

fn main() {
	println(one())
	println(two())
}
