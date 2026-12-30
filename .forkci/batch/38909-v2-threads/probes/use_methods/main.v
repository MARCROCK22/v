fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	println(t.wait().filter(it == x))
	u := spawn f(x)
	println(u.wait().map('<${it}>'))
	w := spawn f(x)
	println(w.wait().first())
}

fn main() {
	run(1)
	run('s')
}
