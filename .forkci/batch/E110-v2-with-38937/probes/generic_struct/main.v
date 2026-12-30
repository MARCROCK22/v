fn first() int {
	return 3
}

struct Box[T] {
	n     int = first()
	value T
}

fn main() {
	first := fn () int {
		return 99
	}
	println('${Box[int]{}.n} ${Box[string]{}.n}')
	println(first())
}
