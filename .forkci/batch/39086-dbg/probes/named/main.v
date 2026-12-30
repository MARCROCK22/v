fn ff[T](x T) []T {
	return [x, x]
}

fn run[T](x T) {
	tt := spawn ff(x)
	rr := tt.wait()
	println(rr)
}

fn main() {
	run(1)
	run('s')
}
