struct Item {
	size int = 3
}

fn main() {
	items := map[string][2]Item{}
	pair := items['a']
	for item in pair {
		println(item.size)
	}
}
