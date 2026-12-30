import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	a := Box[Box[int]]{ q: Box[int]{ q: 8 } }.q.q
	println(a)
	println(value.Thing{}.t)
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
