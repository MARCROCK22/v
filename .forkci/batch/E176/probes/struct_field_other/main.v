type Item = int | string

struct Box {
	item Item
}

struct Other {
	item int
}

const value = Box{
	item: 'abc'
}

fn main() {
	if value.item is string {
		if true {
			value := Other{9}
			println(value.item + 1)
		}
		println(value.item.len)
	}
}
