@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn id[T](x T) T {
	return x
}

fn main() {
	assert id(1) == 1
	println(Box[thing]{thing{5}}.v.n)
}
