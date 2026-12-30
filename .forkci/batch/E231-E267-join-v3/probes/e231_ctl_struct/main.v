fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

fn main() {
	println(Item{}.text)
}
