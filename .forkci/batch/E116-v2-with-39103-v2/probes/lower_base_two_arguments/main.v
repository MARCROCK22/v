@[generated]
module main

struct thing {
	n int
}

enum level {
	low
	high
}

struct box[T] {
	v T
}

struct pair[A, B] {
	a A
	b B
}

fn (b box[T]) get() T {
	return b.v
}

fn main() {
	println(pair[thing, int]{thing{5}, 6}.a.n)
	println(pair[int, thing]{5, thing{6}}.b.n)
	p := pair[thing, level]{
		a: thing{7}
		b: .high
	}
	println(p.b)
}
