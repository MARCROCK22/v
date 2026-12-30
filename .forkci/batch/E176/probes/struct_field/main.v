type Item = int | string

struct Box {
	item Item
}

const value = Box{
	item: 'abc'
}

fn main() {
	if value.item is string {
		println(value.item.len)
		if true {
			value := Box{
				item: 9
			}
			println(value.item)
			if value.item is int {
				println(value.item + 1)
			}
		}
		println(value.item.len)
	}
}
