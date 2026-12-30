fn run[T](x T) {
	pair := fn [U](y U) []U {
		return [y, y]
	}
	println(pair[T](x))
}

fn main() {
	run(1)
	run('s')
}
