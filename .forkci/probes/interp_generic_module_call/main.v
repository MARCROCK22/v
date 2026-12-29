import mod

fn show[T](x T) string {
	return '${mod.id[T](x)}'
}

fn main() {
	println(show(3))
	println(show('a'))
}
