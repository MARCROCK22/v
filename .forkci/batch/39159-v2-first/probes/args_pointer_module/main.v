import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	a := Box[&Item]{ q: &Item{} }.q.n
	println(a)
	println(value.Thing{}.t)
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
