import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

fn main() {
	println(shapes.value_of(Box[int]{1}))
}
