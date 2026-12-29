fn run[T](x T) []T {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	return pair
}

fn main() {
	println(run(1))
}
