fn run[T](x T, c int) {
	f := match c {
		0 {
			fn [T](x T) []T {
				return [x]
			}
		}
		else {
			fn [T](x T) []T {
				return [x, x]
			}
		}
	}
	println(f(x))
	println(f[T](x))
}

fn main() {
	run(1, 0)
	run('s', 1)
}
