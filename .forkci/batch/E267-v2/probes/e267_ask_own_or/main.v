fn find() ?Item {
	return none
}

struct Item {
	size int = (find() or { Item{ size: 1 } }).size
}

fn main() {
	println(Item{}.size)
}
