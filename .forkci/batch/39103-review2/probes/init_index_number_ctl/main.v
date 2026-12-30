@[generated]
module main

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	a := [2]Box[Thing]{init: Box[Thing]{Thing{index}}}
	println(a[0].v.n)
	println(a[1].v.n)
	b := [2]Box[Thing]{init: Box[Thing]{Thing{7}}}
	println(b[1].v.n)
}
