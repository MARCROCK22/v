fn id[U](u U) U {
	return u
}

fn show[U](u U) string {
	return '${U.name} ${u}'
}

type Sum = f64 | string

fn run[T](x T) {
	if x is string {
		println('text')
	}
	w, v := true, x
	r := id(v)
	println(r is string)
	println(w)
}

fn main() {
	run(Sum('abc'))
}
