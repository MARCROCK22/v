struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	a := [2]Box[int]{init: Box[int]{index}}
	println(a[1].v)
	b := [2]Box[Thing]{init: Box[Thing]{Thing{index}}}
	println(b[1].v.n)
}
