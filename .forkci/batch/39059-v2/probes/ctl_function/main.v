fn show[T](list ...T) string {
	return '${T.name} ${list}'
}

fn after[T](name string, list ...T) string {
	return '${name} ${T.name} ${list}'
}

fn main() {
	println(show(1, 2))
	println(show('a'))
	println(show([1]))
	println(show(...[1, 2]))
	println(after('n', 1))
}
