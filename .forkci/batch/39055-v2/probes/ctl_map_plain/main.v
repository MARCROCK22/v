fn text() string {
	return 'plain'
}

struct Item {
	text string = text()
}

fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
