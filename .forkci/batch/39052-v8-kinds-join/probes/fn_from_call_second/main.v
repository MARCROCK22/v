fn make(k int) fn (int) string {
	return fn [k] (n int) string {
		return 'k${k + n}'
	}
}

fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	w, v := true, make(2)
	println(v(2))
	g := id(v)
	println(g(2))
	println(w)
}

fn main() {
	run(1)
	run('s')
}
