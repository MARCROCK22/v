const known = map[string]Item{}

struct Item {
	size int = (known['a'] or { Item{ size: 1 } }).size
}

fn main() {
	println(Item{}.size)
}
