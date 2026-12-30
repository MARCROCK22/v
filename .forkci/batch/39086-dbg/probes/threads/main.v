fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	mut ts := []thread []T{}
	for _ in 0 .. 2 {
		ts << spawn f(x)
	}
	println(ts.wait())
	more := [spawn f(x), spawn f(x)]
	println(more.wait())
}

fn main() {
	run(1)
	run('s')
}
