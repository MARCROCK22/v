import user

struct Box[T] {
	q T
}

fn main() {
	println(user.f())
	b := Box[int]{
		q: 1
	}
	println(b.q)
}
