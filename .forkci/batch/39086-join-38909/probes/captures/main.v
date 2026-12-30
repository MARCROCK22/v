fn run[T](x T, last T) {
	g := fn [last] [T](x T) []T {
		return [x, last]
	}
	u := spawn g(x)
	println(u.wait())
	w := spawn fn [last] [T](x T) []T {
		return [x, last, x]
	}(x)
	println(w.wait())
}

fn main() {
	run(1, 2)
	run('s', 't')
}
