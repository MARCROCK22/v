import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

fn here[A](a A) string {
	b := Box[A]{a}
	return b.owner[string]('a')
}

fn main() {
	println(here(1))
	println(shapes.Box[int]{1}.value)
}
