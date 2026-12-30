import other

struct Mine[B, A] {
	a B
	b A
	n int
}

fn main() {
	println(other.f())
	mine := Mine[int, int]{
		a: 4
		b: 5
		n: 6
	}
	println(mine.a + mine.n)
}
