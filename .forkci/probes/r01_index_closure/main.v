fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(pair[0])
}

fn main() {
	run(1)
}
