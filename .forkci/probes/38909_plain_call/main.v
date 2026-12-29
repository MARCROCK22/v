fn run[T](x T) []T {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	return pair(x)
}

fn main() {
	println(run(1))
	println(run('a'))
}
