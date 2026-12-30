import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

struct Wrap[T] {
	Box[T]
	n int
}

fn main() {
	w := Wrap[int]{
		n: 1
	}
	println(shapes.value_of(w))
}
