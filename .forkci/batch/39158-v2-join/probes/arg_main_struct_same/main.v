import other

struct Box[T] {
	q T
}

fn main() {
	b := Box[int]{
		q: 7
	}
	println(other.same[Box[int]](b).q)
	println(other.same(b).q)
	println(other.f())
}
