fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	mut xs := [][]T{}
	t := spawn f(x)
	xs << t.wait()
	println(xs)
}

fn main() {
	run(1)
	run('s')
}
