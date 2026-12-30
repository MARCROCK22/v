@[generated]
module main

struct generic {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[generic]{generic{5}}.v.n)
}
