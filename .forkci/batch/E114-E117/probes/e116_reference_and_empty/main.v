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
	p := &Pair[thing, int]{
		b: 3
	}
	println(p.b)
	println(Pair[thing, string]{}.b.len)
	println([Pair[thing, int]{thing{1}, 4}][0].b)
}
