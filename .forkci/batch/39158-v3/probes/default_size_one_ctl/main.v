import other

struct Mine[K] {
	a K
	n int
}

fn main() {
	println(other.f())
	mine := Mine[int]{
		a: 4
		n: 6
	}
	println(mine.a + mine.n)
}
