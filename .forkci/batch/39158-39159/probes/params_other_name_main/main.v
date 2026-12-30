import other

struct Box[K] {
	q K
}

fn main() {
	println(other.f())
	mine := Box[int]{
		q: 1
	}
	println(mine.q)
}
