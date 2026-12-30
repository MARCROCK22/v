fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	f := fn [T](x T) T {
		return x
	}
	v, w := spawn f(x), true
	r := v.wait()
	t := show(r)
	println(t)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
