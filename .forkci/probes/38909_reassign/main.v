fn run[T](x T) {
	mut f := fn [T](x T) []T {
		return [x]
	}
	println(f[T](x))
	f = fn [T](x T) []T {
		return [x, x]
	}
	println(f[T](x))
}

fn main() {
	run(1)
}
