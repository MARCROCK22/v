@[generated]
module main

struct thing {
	n int
}

struct Pair[A, B] {
	a A
	b B
}

fn main() {
	println(Pair[int, thing]{6, thing{5}}.b.n)
}
