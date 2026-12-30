import other

struct Box[K, V] {
	k K
	q V
}

fn main() {
	println(other.f())
	mine := Box[string, int]{
		q: 1
	}
	println(mine.q)
}
