fn pair[T](x T) [2]T {
	return [x, x]!
}

fn main() {
	println(pair(1)[..1].str())
}
