fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

struct Box[T] {
	value T
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn (a V) == (b V) bool {
	return Box[int]{a.n}.text() == Box[int]{b.n}.text()
}

fn main() {
	versions := [V{3}, V{1}]
	println(V{1} in versions)
	println(V{2} in versions)
}
