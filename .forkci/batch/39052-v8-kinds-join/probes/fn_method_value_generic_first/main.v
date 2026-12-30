struct Box[T] {
	item T
	f    fn (T) T = unsafe { nil }
}

fn (b Box[T]) get() T {
	return b.item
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
	}
	v, w := b.get, true
	println(v())
	g := id(v)
	println(g())
	println(w)
}

fn main() {
	run(1)
	run('s')
}
