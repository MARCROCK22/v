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

fn here[A](a A) string {
	w := Wrap[A]{
		n: 1
	}
	f := w.owner[string]
	return f('a')
}

fn main() {
	println(here(1))
	println(shapes.Box[int]{1}.value)
}
