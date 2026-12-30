const known = map[string]Item{}

struct Item {
	size int = if item := known['a'] { item.size } else { 3 }
}

fn main() {
	println(Item{}.size)
}
