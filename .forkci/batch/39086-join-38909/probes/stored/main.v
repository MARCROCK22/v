fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	t := spawn f(x)
	r := t.wait()
	println(r)
	println(r[0])
	println(r.len)
}

fn main() {
	run(1)
	run('s')
}
