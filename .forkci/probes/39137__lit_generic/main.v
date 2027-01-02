const saved = [1, 2]!

fn text[T](x T) string {
	return '${x}'
}

fn first[T](x [2]T) T {
	return x[0]
}

fn main() {
	println(text(saved))
	println(first(saved))
}
