fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	more := [spawn f(x), spawn f(x)]
	println(more.wait())
}

fn main() {
	run(1)
	run('s')
}
