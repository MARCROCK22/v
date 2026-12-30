fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	println('${wrap(1)[..1]} ${wrap('b')[..1]} ${wrap(2.5)[..1]}')
}
