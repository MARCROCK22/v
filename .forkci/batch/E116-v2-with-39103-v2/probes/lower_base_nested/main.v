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
	b := box[box[thing]]{
		v: box[thing]{
			v: thing{4}
		}
	}
	println(b.v.v.n)
	a := box[[]thing]{
		v: [thing{5}]
	}
	println(a.v[0].n)
}
