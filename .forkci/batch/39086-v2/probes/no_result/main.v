fn run[T](x T) {
	f := fn [T](x T) {
		println(x)
	}
	t := spawn f(x)
	t.wait()
}

fn main() {
	run(1)
	run('s')
}
