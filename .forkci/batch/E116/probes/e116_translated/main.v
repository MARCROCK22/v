@[translated]
module main

struct thing {
	n int
}

struct Pair[A, B] {
	a A
	b B
}

fn main() {
	println(Pair[thing, int]{thing{5}, 6}.b)
}
