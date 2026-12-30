import other

struct Pair[T] {
	p T
}

type Box[T] = Pair[T]

fn main() {
	b := Box[int](Pair[int]{
		p: 6
	})
	println(b.p)
	println(other.f())
}
