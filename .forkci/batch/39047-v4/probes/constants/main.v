import shapes

struct Item {
	n int = 4
}

struct Box {
	item  shapes.Item = $zero(shapes.Item)
	local Item        = $zero(Item)
}

const local_item = $zero(Item)
const imported_item = $zero(shapes.Item)

fn main() {
	println(local_item.n)
	println(imported_item.n)
	box := Box{}
	println(box.item.n + box.local.n)
}
