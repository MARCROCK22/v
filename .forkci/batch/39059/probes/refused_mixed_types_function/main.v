fn show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn main() {
	println(show(1, 'a'))
}
