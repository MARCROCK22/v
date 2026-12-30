import mid
import mid2
import other

struct Box[T] {
	q T
}

fn main() {
	println(other.f())
	println(mid.get().x)
	println(mid2.text() is string)
	b := Box[int]{
		q: 1
	}
	println(b.q)
}
