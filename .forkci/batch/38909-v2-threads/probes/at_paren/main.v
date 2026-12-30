fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	println((spawn f(x)).wait())
}

fn main() {
	run(1)
	run('s')
}
