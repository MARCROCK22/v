fn run[T](x T) {
	f := fn [T](n int, xs ...T) []T {
		return xs[..n]
	}
	println(f[T](1, x, x))
	println(f[T](2, ...[x, x, x]))
}

fn main() {
	run(1)
	run('s')
}
