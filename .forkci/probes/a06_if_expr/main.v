fn run[T](x T, c bool) {
	f := if c {
		fn [T](x T) []T {
			return [x]
		}
	} else {
		fn [T](x T) []T {
			return [x, x]
		}
	}
	println(f[T](x))
	println(f(x))
}

fn main() {
	run(1, true)
	run('s', false)
}
