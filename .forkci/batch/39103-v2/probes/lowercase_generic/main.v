@[generated]
module main

struct thing {
	n int
}

struct box[T] {
	v T
}

fn (b box[T]) get() T {
	return b.v
}

fn main() {
	println(box[thing]{thing{5}}.v.n)
	b := box[thing]{
		v: thing{6}
	}
	println(b.get().n)
	println(box[int]{7}.get())
}
