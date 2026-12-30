import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	a := Box[[]int]{ q: [1, 2] }.q.len
	println(a)
	println(value.Thing{}.t)
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
