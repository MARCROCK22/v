@[generated]
module main

const width = 3

struct Row {
	n int
}

struct Box[T] {
	v T
}

fn rows() int {
	r := [width]Row{}
	return r.len
}

fn boxed() int {
	struct width {
		n int
	}

	b := Box[width]{
		v: width{5}
	}
	return b.v.n
}

fn main() {
	println(rows())
	println(boxed())
}
