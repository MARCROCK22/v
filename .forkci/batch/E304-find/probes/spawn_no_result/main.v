fn run[T](x T) {
	f := fn [U](y U) {
		println(y)
	}
	t := spawn f[T](x)
	t.wait()
}

fn main() {
	run(1)
	run('s')
}
