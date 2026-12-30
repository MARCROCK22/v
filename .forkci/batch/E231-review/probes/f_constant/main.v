fn same(value string) string {
	return value
}

const word = same('word')

struct Item {
	text string = word
}

struct First {
	item Item
}

struct Second {
	item Item
}

type Either = First | Second

fn main() {
	e := Either(First{
		item: Item{
			text: 'given'
		}
	})
	println(e.item.text)
}
