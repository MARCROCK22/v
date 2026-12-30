fn run[T](x T) {
	ff := fn [T](x T) []T {
		return [x, x]
	}
	tt := spawn ff(x)
	rr := tt.wait()
	println(rr)
}

fn main() {
	run(1)
	run('s')
}
