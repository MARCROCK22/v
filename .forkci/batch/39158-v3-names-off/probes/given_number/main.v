import other

struct Pair[B, A] {
	a B
	b A
	n int
}

fn main() {
	println(other.f())
	mine := Pair[int, int]{
		a: 4
		b: 5
		n: 6
	}
	println(mine.a + mine.n)
}
