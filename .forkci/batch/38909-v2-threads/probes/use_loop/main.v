fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	for v in t.wait() {
		println(v)
	}
}

fn main() {
	run(1)
	run('s')
}
