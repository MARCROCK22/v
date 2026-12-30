fn run[T](x T) {
	f := fn [T](x T) ?[][]T {
		return [[x]]
	}
	t := spawn f(x)
	r := t.wait() or { [][]T{} }
	println(r)
}

fn main() {
	run(1)
	run('s')
}
