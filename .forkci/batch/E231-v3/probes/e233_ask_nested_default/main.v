fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
	size int    = 3
}

struct Deep {
	item Item
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn main() {
	e := Either(First{
		deep: Deep{
			item: Item{
				text: 'given'
			}
		}
	})
	println(e.deep.item.text)
}
