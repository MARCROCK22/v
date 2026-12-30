import other

struct Box[K] {
	a K
	n int
}

fn main() {
	println(other.f())
	mine := Box[int]{
		a: 4
		n: 6
	}
	println(mine.a + mine.n)
}
