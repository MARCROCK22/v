fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	r := t.wait()
	println(show(r))
	u := spawn f(x)
	println(show(u.wait()))
}

fn main() {
	run(1)
	run('s')
}
