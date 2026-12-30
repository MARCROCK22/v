fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	v := f(x).len
	r := show(v)
	println(r)
}

fn main() {
	run(1)
	run('s')
}
