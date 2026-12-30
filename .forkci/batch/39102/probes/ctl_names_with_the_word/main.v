@[generated]
module main

struct nongeneric {
	n int
}

struct generics {
	n int
}

struct generic_ {
	n int
}

fn id[T](x T) T {
	return x
}

fn main() {
	a := nongeneric{1}
	b := generics{2}
	c := generic_{3}
	println(id(a).n + id(b).n + id(c).n)
}
