fn show[U](u U) string {
	return '${U.name} ${u}'
}

fn run[T](f fn (T) []T, x T) {
	t := spawn f(x)
	r := t.wait()
	println(show(r))
	u := spawn f(x)
	println(show(u.wait()))
}

fn main() {
	run(fn (x int) []int {
		return [x]
	}, 1)
	run(fn (x string) []string {
		return [x]
	}, 's')
}
