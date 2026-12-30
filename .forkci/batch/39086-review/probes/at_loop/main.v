fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	ts := [spawn f(x), spawn f(x)]
	for t in ts {
		println(t.wait())
	}
}

fn main() {
	run(1)
	run('s')
}
