fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	mut r := [x]
	t := spawn f(x)
	r = t.wait()
	println(r)
}

fn main() {
	run(1)
	run('s')
}
