struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	a := [2]Thing{init: Thing{index}}
	println(a[1].n)
	b := []Thing{len: 2, init: Thing{index}}
	println(b[1].n)
}
