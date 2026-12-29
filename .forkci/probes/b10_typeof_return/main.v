fn run[T](x T) {
	f := fn [T](x T) typeof([x]) {
		return [x, x]
	}
	println(f[T](x))
}

fn main() {
	run(1)
	run('s')
}
