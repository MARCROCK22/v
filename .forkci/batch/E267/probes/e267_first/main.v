const words = ['first', 'last']

struct Item {
	text string = words.first()
}

fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
