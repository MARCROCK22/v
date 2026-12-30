@[generated]
module main

struct thing {
	n int
}

struct Pair[A, B] {
	a A
	b B
}

fn pair[A, B](a A, b B) Pair[A, B] {
	return Pair[A, B]{a, b}
}

fn sum(p Pair[thing, int]) int {
	return p.a.n + p.b
}

fn main() {
	println(sum(pair(thing{2}, 3)))
	println(pair(1, thing{4}).b.n)
}
