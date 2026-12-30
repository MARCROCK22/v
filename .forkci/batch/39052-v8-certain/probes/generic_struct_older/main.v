fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

struct Box[T] {
	item T
}

fn run[T](x T) {
	if x == x {
		v := [x]
		println(v.len)
	}
	b := Box[T]{x}
	w, v := true, b.item
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
