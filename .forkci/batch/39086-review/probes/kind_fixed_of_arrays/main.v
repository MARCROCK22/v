fn run[T](x T) {
	f := fn [T](x T) [2][]T {
		return [[x], [x]]!
	}
	t := spawn f(x)
	r := t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
