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
	p := Pair[thing, thing]{
		a: thing{5}
		b: thing{6}
	}
	println(p.a.n + p.b.n)
}
