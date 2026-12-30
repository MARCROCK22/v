fn run[T](x T) {
	f := fn [T](x T) int {
		return 2
	}
	t := spawn f(x)
	println(t.wait())
}

fn main() {
	run(1)
	run('s')
}
