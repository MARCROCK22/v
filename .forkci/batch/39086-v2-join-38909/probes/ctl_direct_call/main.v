fn run[T](x T) {
	f := fn [T](x T) []T {
		return [x, x]
	}
	r := f(x)
	println(r)
	println(f(x))
}

fn main() {
	run(1)
	run('s')
}
