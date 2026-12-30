struct Box[T] {
	item T
	f    fn (T) T = unsafe { nil }
}

fn (b Box[T]) get() T {
	return b.item
}

fn same[T](x T) T {
	return x
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	b := Box[T]{
		item: x
		f:    same[T]
	}
	v, w := b.f, true
	println(v(x))
	g := id(v)
	println(g(x))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
