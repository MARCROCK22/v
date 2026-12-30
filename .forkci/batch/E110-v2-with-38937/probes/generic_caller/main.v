import m

fn show[T](x T) string {
	first := fn () int {
		return 99
	}
	return '${m.Box{}.n} ${first()} ${x}'
}

fn main() {
	println(show(1))
	println(show('x'))
}
