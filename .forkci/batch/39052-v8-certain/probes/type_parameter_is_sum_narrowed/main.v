fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

type Sum = f64 | string

fn run[T](x T) {
	if x is string {
		w, v := true, x
		r := show(v)
		println(r)
		println(w)
	}
}

fn main() {
	run(Sum('abc'))
}
