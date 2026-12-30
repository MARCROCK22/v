struct Item {
	n    int = 4
	name string
}

const item = $new(Item)

fn main() {
	println(item.n)
}
