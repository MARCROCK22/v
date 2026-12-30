struct Item {
	size int = 3
}

fn main() {
	items := map[string]Item{}
	println(items['a'].size)
}
