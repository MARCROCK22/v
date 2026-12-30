import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

struct Item {
	n int
}

fn main() {
	println(shapes.here(Item{1}))
}
