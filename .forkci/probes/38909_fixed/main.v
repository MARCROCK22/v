fn run[T](x T) [2]T {
	pair := fn [T](x T) [2]T {
		return [x, x]!
	}
	return pair[T](x)
}

fn main() {
	println(run(2))
}
