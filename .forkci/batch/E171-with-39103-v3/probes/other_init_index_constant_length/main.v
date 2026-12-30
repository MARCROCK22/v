const size = 2

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	a := [size]Thing{init: Thing{index}}
	println(a[1].n)
	b := [size]Box[Thing]{init: Box[Thing]{Thing{index}}}
	println(b[1].v.n)
}
