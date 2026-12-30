@[translated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	b := Box[thing]{
		v: thing{5}
	}
	println(b.v.n)
	println(Box[thing]{thing{6}}.v.n)
}
