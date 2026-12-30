struct Item {
	text string = mark('item')
}

fn mark[T](x T) T {
	return x
}

fn items() map[string]Item {
	return map[string]Item{}
}

struct Outer {
	label string = items()['a'].text
}

fn main() {
	println(Outer{}.label)
}
