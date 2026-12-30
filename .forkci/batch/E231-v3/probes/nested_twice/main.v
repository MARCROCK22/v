fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct Middle {
	item Item
}

struct Deep {
	middle Middle
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.middle.item.text
}

fn main() {
	deep := Deep{
		middle: Middle{
			item: Item{
				text: 'given'
			}
		}
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
