import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

fn here[A](a A) string {
	b := Box[A]{a}
	f := b.owner[string]
	return f('a')
}

fn main() {
	println(here(1))
	println(here('s'))
	println(shapes.value_of(shapes.Box[int]{1}))
}
