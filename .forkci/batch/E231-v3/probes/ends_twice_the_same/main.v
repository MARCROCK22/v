fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

struct Deep {
	one Item
	two Item
}

struct First {
	deep Deep
}

struct Second {
	deep Deep
}

type Either = First | Second

fn read(e Either) string {
	return e.deep.one.text + e.deep.two.text
}

fn main() {
	deep := Deep{
		one: Item{
			text: 'one'
		}
		two: Item{
			text: 'two'
		}
	}
	println(read(First{
		deep: deep
	}))
	println(read(Second{
		deep: deep
	}))
}
