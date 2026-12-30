import shapes

struct Item {
	name string = 'main'
}

fn own[T](_ T) string {
	item := $zero(Item)
	other := $zero(shapes.Item)
	return '${item.name} ${other.name}'
}

fn main() {
	println(shapes.item_name('a'))
	println(shapes.item_name(Item{}))
	println(shapes.new_item_name(1))
	println(own('a'))
	println(own(shapes.Item{}))
}
