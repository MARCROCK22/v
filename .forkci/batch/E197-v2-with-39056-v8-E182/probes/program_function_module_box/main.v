import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

fn here[A](a A) string {
	b := shapes.Box[A]{a}
	f := b.owner[string]
	return f('a')
}

fn main() {
	println(here(1))
}
