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
	v := spawn f(x)
	r := v.wait()
	t := show(r)
	println(t)
}

fn main() {
	run(1)
	run('s')
}
