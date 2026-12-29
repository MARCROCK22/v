fn run[T](x T) {
	a, b := fn [T](x T) []T {
		return [x]
	}, fn [T](x T) map[string]T {
		return {
			'k': x
		}
	}
	println(a[T](x))
	println(b[T](x))
}

fn main() {
	run(1)
	run('s')
}
