fn id[U](x U) U {
	return x
}

fn name_of[U](_ U) string {
	return U.name
}

fn bigger[U](a U, b U) U {
	return if a > b { a } else { b }
}

struct Box[T] {
mut:
	items []T
}

fn (mut b Box[T]) add[U](x T, u U) string {
	for v in 0 .. 1 {
		b.items << x
		println(id(v) == 0)
	}
	v, w := u, b.items
	y := id(v)
	z := id(w)
	return '${y} ${z}'
}

fn Box.of[T](x T) Box[T] {
	v, w := x, [x, x]
	y := id(w)
	return Box[T]{
		items: if y[0] == id(v) { y } else { []T{} }
	}
}

fn main() {
	mut b := Box.of('s')
	println(b.add('t', 1.5))
	mut c := Box.of(1)
	println(c.add(2, 'u'))
}
