import other

struct Box[K] {
	q K
	l K
	s K
}

fn main() {
	println(other.f())
	println(other.Box[string]{}.l)
	list := []other.Box[int]{len: 1}
	println(list[0].l)
	mine := Box[int]{
		q: 1
	}
	println(mine.q)
}
