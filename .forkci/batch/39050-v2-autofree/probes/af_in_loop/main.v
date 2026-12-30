fn wrap[T](x T) []T {
	return [x, x]
}

fn show[T](x T) string {
	mut out := []string{}
	for i in 0 .. 2 {
		out << wrap(x)[i].str()
	}
	return out.join('-')
}

fn main() {
	println(show(1))
	println(show('a'))
}
