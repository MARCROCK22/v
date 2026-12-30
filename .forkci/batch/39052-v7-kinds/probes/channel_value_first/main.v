fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	ch := chan []T{cap: 1}
	ch <- [x]
	v, w := <-ch, true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
