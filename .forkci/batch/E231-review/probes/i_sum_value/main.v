fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Thing = Item | int

fn show(thing Thing) string {
	if thing is Item {
		return thing.text
	}
	return 'other'
}

fn main() {
	flag := arguments().len > 0
	item, n := if flag {
		Thing(Item{
			text: 'a'
		}), 1
	} else {
		Thing(5), 2
	}
	println('${show(item)} ${n}')
}
