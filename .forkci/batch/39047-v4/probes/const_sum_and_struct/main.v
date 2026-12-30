struct Item {
	n    int = 4
	name string
}

type Value = Item | int

const item = $zero(Item)
const value = $zero(Value)
const items = [$zero(Item)]

struct Box {
	item Item
}

const box = Box{
	item: $zero(Item)
}

fn main() {
	println(item.n)
	println(item == Item{})
	println(item.name.len)
	println(value is Item)
	println(items[0].n)
	println(box.item.n)
}
