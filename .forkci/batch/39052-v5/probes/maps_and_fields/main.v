fn id[T](x T) T {
	return x
}

struct Box[T] {
	item T
	list []T
}

fn run[T](x T) {
	if true {
		v := [x]
		println(v)
	}
	b := Box[T]{
		item: x
		list: [x, x]
	}
	v, w := b.item, b.list
	y := id(v)
	println(y)
	z := id(w)
	println(z)
	m := {
		'k': x
	}
	k, e := m.clone(), b.list[0]
	km := id(k)
	println(km['k'])
	q := id(e)
	println(q)
}

fn main() {
	run(1)
	run('s')
}
