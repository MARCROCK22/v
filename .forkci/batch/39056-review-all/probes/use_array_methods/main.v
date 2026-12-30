struct Limits {
	max int
}

fn (l Limits) short[T](x T) bool {
	return x.str().len <= l.max
}

fn (l Limits) show[T](x T) string {
	return '<${x}>'
}

fn (l Limits) by_text[T](a &T, b &T) int {
	return compare_strings((*b).str(), (*a).str())
}

fn run[A](xs []A) {
	l := Limits{2}
	println(xs.filter(l.short[A]).len)
	println(xs.map(l.show[A]))
	println(xs.any(l.short[A](it)))
	mut ys := xs.clone()
	ys.sort_with_compare(l.by_text[A])
	println(ys)
}

fn main() {
	run([1, 200, 30])
	run(['a', 'bcd'])
}
