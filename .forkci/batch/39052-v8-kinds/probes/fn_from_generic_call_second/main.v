fn keep[T](x T) fn () T {
	return fn [x] () T {
		return x
	}
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, keep(x)
	println(v())
	g := id(v)
	println(g())
	println(w)
}

fn main() {
	run(1)
	run('s')
}
