fn first(value string) string {
	return second(value) + '1'
}

fn second(value string) string {
	return value + word
}

const word = '2'.repeat(2)

struct Item {
	text string = first('item')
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
