import other

struct Box[T] {
	q T
}

fn main() {
	println(other.f())
	mine := Box[int]{
		q: 1
	}
	println(mine.q)
}
