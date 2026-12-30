fn start[T](f fn (T) []T, x T) thread []T {
	return spawn f(x)
}

fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := start(f, x)
	r := t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
