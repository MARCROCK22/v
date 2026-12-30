fn run[T](x T) {
	f := fn [T](x T) fn () []T {
		return fn [x] [T]() []T {
			return [x]
		}
	}
	t := spawn f(x)
	g := t.wait()
	println(g())
}

fn main() {
	run(1)
	run('s')
}
