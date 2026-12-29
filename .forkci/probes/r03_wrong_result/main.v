fn run[T](x T) string {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	return pair[T](x)
}

fn main() {
	println(run(1))
}
