struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	b := Box[[2]int]{
		v: [1, 2]!
	}
	println(b.v[1])
}
