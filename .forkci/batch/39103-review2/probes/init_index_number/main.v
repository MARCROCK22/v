@[generated]
module main

struct thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	a := [2]Box[thing]{init: Box[thing]{thing{index}}}
	println(a[0].v.n)
	println(a[1].v.n)
	b := [2]Box[thing]{init: Box[thing]{thing{7}}}
	println(b[1].v.n)
}
