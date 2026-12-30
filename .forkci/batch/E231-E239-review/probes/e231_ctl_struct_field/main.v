fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct Holder {
	item Item
}

fn main() {
	println(Holder{}.item.text)
}
