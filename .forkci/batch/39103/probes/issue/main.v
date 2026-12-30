@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[thing]{thing{5}}.v.n)
}
