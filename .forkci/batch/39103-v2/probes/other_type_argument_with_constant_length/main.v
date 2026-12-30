const size = 2

struct Thing {
	n int
}

struct Box[T] {
	v T
}

fn main() {
	b := Box[[size]int]{
		v: [1, 2]!
	}
	println(b.v[1])
}
