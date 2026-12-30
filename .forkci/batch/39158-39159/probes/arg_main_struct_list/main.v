import other

struct Box[T] {
	q T
}

fn main() {
	b := Box[int]{
		q: 7
	}
	println(other.list[Box[int]](b)[0].q)
	println(other.f())
}
