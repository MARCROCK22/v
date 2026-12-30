fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Other = Item

struct Deep {
	item Other
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.item.text
}

fn main() {
	deep := Deep{
		item: Other(Item{
			text: 'given'
		})
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
