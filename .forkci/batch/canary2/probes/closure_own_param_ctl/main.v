fn run[T](x T) {
	show := fn [T](y T) string {
		return 'value ${y}'
	}
	println(show[T](x))
}

fn main() {
	run(1)
	run('s')
}
