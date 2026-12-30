fn run[T](x T) {
	g := fn [T](x T) []T {
		f := fn [T](y T) []T {
			return [y]
		}
		t := spawn f(x)
		mut r := t.wait()
		r << x
		return r
	}
	t := spawn g(x)
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
