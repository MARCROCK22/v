fn run[T](x T) {
	pair := fn [T](x T) []T {
		return [x, x]
	}
	println(pair.len)
	for v in pair {
		println(v)
	}
}

fn main() {
	run(1)
}
