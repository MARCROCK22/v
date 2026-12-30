import shop

fn made(value string) string {
	return value + '?'
}

struct Item {
	text string = made('main')
}

type Thing = Item | int

struct Outer {
	thing Thing
}

fn show(thing Thing) string {
	if thing is Item {
		return thing.text
	}
	return 'other'
}

fn main() {
	o := Outer{}
	println(show(o.thing))
	println(shop.Item{
		text: 'x'
	}.text)
}
