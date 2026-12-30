import os

struct Item {
	text string = os.base('a/item')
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
