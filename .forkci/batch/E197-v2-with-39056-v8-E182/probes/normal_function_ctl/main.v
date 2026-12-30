import shapes

struct Box[T] {
	value T
}

fn (b Box[T]) owner[U](_ U) string {
	return 'main ${T.name} ${U.name}'
}

fn main() {
	a := Box[int]{1}
	f := a.owner[string]
	b := shapes.Box[int]{1}
	g := b.owner[string]
	println(f('a'))
	println(g('a'))
}
