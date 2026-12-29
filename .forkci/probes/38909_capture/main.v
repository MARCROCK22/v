fn run[T](x T, last T) []T {
	add := fn [last] [T](x T) []T {
		return [x, x, last]
	}
	return add[T](x)
}

fn main() {
	println(run(1, 7))
}
