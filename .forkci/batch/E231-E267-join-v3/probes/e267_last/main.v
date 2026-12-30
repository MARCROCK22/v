const words = ['first', 'last']

struct Item {
	text string = words.last()
}

fn main() {
	items := map[string]Item{}
	println(items['a'].text)
}
