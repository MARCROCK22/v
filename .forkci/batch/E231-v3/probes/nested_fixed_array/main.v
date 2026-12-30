fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct Deep {
	items [2]Item
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.items[1].text
}

fn main() {
	deep := Deep{
		items: [Item{
			text: 'one'
		}, Item{
			text: 'two'
		}]!
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
