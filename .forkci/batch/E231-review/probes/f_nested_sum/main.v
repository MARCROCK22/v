fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct First {
	item Item
}

struct Second {
	item Item
}

type Either = First | Second

struct Third {
	item Item
}

type Any = Either | Third

fn main() {
	e := Any(Third{
		item: Item{
			text: 'given'
		}
	})
	println(e.item.text)
}
