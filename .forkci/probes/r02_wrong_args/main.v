fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(pair[T](x, x))
}

fn main() {
	run(1)
}
