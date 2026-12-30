struct Box[T] {
	item T
}

fn (b Box[T]) own[T]() T {
	return b.item
}

fn (b Box[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn run[A](a A) {
	b := Box[A]{a}
	f := b.own[A]
	println(f())
	g := b.both[A, int]
	println(g(1))
}

fn main() {
	run(1.5)
	run('s')
}
