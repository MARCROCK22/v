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

fn (e Either) text() string {
	return e.item.text
}

fn main() {
	e := Either(First{
		item: Item{
			text: 'given'
		}
	})
	println(e.text())
}
