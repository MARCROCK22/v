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
	return Pair[A, B]{
		a: a
		b: b
	}
}

fn second(p Pair[thing, int]) int {
	return p.b
}

fn main() {
	println(second(pair[thing, int](thing{5}, 6)))
}
