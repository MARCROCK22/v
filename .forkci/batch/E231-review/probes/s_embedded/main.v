fn same(value string) string {
	return value
}

struct Item {
	text string = same('item')
}

type Thing = Item | int

struct Base {
	thing Thing
}

struct Outer {
	Base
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
}
