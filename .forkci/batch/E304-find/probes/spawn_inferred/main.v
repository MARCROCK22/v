fn run[T](x T) {
	f := fn [U](y U) []U {
		return [y, y]
	}
	t := spawn f(x)
	r := t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
