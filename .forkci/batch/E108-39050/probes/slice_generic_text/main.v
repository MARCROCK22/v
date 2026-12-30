fn text[T](x T) string {
	return '${x}bc'
}

fn main() {
	println(text(1)[..2].str())
}
