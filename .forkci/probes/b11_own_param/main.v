fn run[T](x T) {
	f := fn [U](y U) []U {
		return [y, y]
	}
	println(f[T](x))
}

fn main() {
	run(1)
	run('s')
}
