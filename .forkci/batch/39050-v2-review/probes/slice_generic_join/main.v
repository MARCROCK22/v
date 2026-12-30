fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println(wrap('a')[..1].join('-'))
}
