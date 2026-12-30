struct Item {
	text string = show(4)
}

fn show[T](value T) string {
	return 'show ${value}'
}

fn main() {
	println(show('x'))
	items := map[string]Item{}
	println(items['a'].text)
}
