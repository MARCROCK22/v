const known = map[string]Item{}

fn lookup(name string) int {
	return (known[name] or { Item{ size: 1 } }).size
}

struct Item {
	size int = lookup('a')
}

fn main() {
	println(Item{}.size)
}
