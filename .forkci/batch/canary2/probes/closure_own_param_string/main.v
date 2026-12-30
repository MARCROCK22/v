fn run[T](x T) {
	show := fn [U](y U) string {
		return 'value ${y}'
	}
	println(show[T](x))
}

fn main() {
	run(1)
	run('s')
}
