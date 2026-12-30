@[generated]
module main

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	println(Box[Thing]{Thing{5}}.v.n)
}
