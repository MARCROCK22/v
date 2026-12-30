import other

struct Box[T] {
	q T
}

fn main() {
	b := Box[int]{
		q: 7
	}
	h := other.Holder[Box[int]]{
		v: b
	}
	println(h.v.q)
	println(other.Holder[Box[int]]{}.v.q)
	println(other.f())
}
