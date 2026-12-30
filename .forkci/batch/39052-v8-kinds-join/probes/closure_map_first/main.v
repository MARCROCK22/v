fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	f := fn (n int) f64 {
		return f64(n) + 0.5
	}
	v, w := {
		'k': f(1)
	}, true
	r := show(v)
	println(r)
	println(w)
}

fn main() {
	run(1)
	run('s')
}
