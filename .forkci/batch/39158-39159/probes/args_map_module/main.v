import value

struct Box[T] {
	q T
}

struct Item {
	n int = 3
}

fn main() {
	a := Box[map[string]int]{ q: {
		'a': 5
	} }.q['a']
	println(a)
	println(value.Thing{}.t)
	other := value.Box[int]{
		v: 5
	}
	println(other.v)
}
