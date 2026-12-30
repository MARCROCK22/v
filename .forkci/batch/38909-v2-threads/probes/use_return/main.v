fn run[T](x T) []T {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	return t.wait()
}

fn main() {
	println(run(1))
	println(run('s'))
}
