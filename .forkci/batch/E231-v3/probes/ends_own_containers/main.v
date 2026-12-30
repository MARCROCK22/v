fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct Deep {
	item Item
	next &Deep = unsafe { nil }
	list []Deep
	found ?&Deep
	names map[string]Deep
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
		item: Item{
			text: 'given'
		}
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
