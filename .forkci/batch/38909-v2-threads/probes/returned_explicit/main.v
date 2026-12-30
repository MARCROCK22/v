fn start[T](f fn (T) []T, x T) thread []T {
	return spawn f(x)
}

fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := start[T](f, x)
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
