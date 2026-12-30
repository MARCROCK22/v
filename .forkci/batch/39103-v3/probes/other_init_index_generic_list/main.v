struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	a := []Box[int]{len: 2, init: Box[int]{index}}
	println(a[1].v)
	b := []Box[Thing]{len: 2, init: Box[Thing]{Thing{index}}}
	println(b[1].v.n)
}
