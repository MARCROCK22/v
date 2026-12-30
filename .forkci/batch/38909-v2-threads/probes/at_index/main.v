fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	ts := [spawn f(x), spawn f(x)]
	println(ts[0].wait())
	r := ts[1].wait()
	println(r.len)
}

fn main() {
	run(1)
	run('s')
}
