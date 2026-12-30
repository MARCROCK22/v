fn same[T](value T) T {
	return value
}
struct Item {
	text string = same('item')
	size int = 3
}
struct Shop {
	items map[string]Item
}

fn main() {
	shop := Shop{}
	println(shop.items['a'].text)
}
