@[generated]
module main

struct Thing {
	n int
}

struct Pair[A, B] {
	a A
	b B
}

fn main() {
	println(Pair[Thing, int]{Thing{5}, 6}.b)
	println(Pair[int, Thing]{6, Thing{5}}.b.n)
}
