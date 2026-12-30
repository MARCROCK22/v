import other

struct Box[T] {
	q T
}

fn main() {
	b := Box[int]{
		q: 7
	}
	println(other.wrap[Box[int]](b).a.q)
	println(other.wrap(b).k)
	println(other.f())
}
