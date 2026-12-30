struct Plain {
	n int
}

fn (p Plain) text() string {
	return 'p${p.n}'
}

fn make[T](x T) string {
	return Plain{
		n: 1
	}.text() + T.name
}

fn main() {
	println(make(2))
	println(make('a'))
}
