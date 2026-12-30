struct Item {
	text string = mark('item')
}

fn mark(x string) string {
	return x
}

fn same[T](x T) T {
	return x
}

fn items() map[string]Item {
	return map[string]Item{}
}

fn show() {
	println(items()['a'].text)
}

fn main() {
	println(same(7))
	show()
}
