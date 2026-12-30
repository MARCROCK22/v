struct Item {
	size int = 3
}

fn main() {
	items := map[string][2]Item{}
	println(items['a'][0].size)
}
